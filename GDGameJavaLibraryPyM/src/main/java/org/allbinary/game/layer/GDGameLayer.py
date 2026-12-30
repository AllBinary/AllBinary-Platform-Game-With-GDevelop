#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
#
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
#
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
#
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
import time
from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.text.TextChangeListener import TextChangeListener
from org.allbinary.canvas.Processor import Processor
from org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer import MultiPlayerGameLayer


@java_inherited_overloads
class GDGameLayer(MultiPlayerGameLayer):
    HACK_ANIMATION_NAME: str = "ttack"
    NO_TILE_SURFACES: list[int] = [0] * (0)
    NO_WORLD_IMAGE: list[GDWorldImage] = [None] * (0)
    SHARED_FRAME_FACTORY: list[AnimationInterfaceFactoryInterface] = None
    NO_EMITTERS: list[GDParticleEmitter] = [None] * (0)
    MAX_ANDROID_SPRITE_EDGE: int = 2048
    @java_inherited_overloads
    class MoveProcessor(Processor):
        def _java_defaults(self):
            vars(self).setdefault("gameLayer", None)

        def _init_fields(self) -> None:
            if "gameLayer" not in vars(self): self.gameLayer: GDGameLayer = None
        

        def __init__(self, gameLayer: GDGameLayer) -> None:
            __class__._java_defaults(self)
            super().__init__()
            __class__._init_fields(self)
            self.gameLayer = gameLayer
        

        # throws Exception
        def processt(self, timeDelta: long) -> None:
            self.gameLayer.move()
    @java_inherited_overloads
    class MoveAndUpdateProcessor(Processor):
        def _java_defaults(self):
            vars(self).setdefault("gameLayer", None)

        def _init_fields(self) -> None:
            if "gameLayer" not in vars(self): self.gameLayer: GDGameLayer = None
        

        def __init__(self, gameLayer: GDGameLayer) -> None:
            __class__._java_defaults(self)
            super().__init__()
            __class__._init_fields(self)
            self.gameLayer = gameLayer
        

        # throws Exception
        def processt(self, timeDelta: long) -> None:
            self.gameLayer.move()
            self.gameLayer.updateGDObject(timeDelta)
    @java_inherited_overloads
    class GDTextChangeListener(TextChangeListener):
        def _java_defaults(self):
            vars(self).setdefault("gameLayer", None)

        def _init_fields(self) -> None:
            if "gameLayer" not in vars(self): self.gameLayer: GDGameLayer = None
        

        def __init__(self, gameLayer: GDGameLayer) -> None:
            __class__._java_defaults(self)
            super().__init__()
            __class__._init_fields(self)
            self.gameLayer = gameLayer
        

        def onMeasure(self) -> None:
            if not (self.gameLayer.centeredTextBox):
                self.gameLayer.onMeasure()
    def _java_defaults(self):
        vars(self).setdefault("stringUtil", None)
        vars(self).setdefault("frameUtil", None)
        vars(self).setdefault("scaleFactorFactory", None)
        vars(self).setdefault("SCALE_FACTOR", 0)
        vars(self).setdefault("SCALE_FACTOR2", 0)
        vars(self).setdefault("quarterWidth", 0)
        vars(self).setdefault("quarterHeight", 0)
        vars(self).setdefault("combatBaseBehaviorP", None)
        vars(self).setdefault("initIndexedAnimationInterfaceArrayP", None)
        vars(self).setdefault("indexedAnimationInterfaceArrayP", None)
        vars(self).setdefault("resetAnimationBehavior", None)
        vars(self).setdefault("velocityInterface", None)
        vars(self).setdefault("realX", 0)
        vars(self).setdefault("realY", 0)
        vars(self).setdefault("dimensionalBehavior", None)
        vars(self).setdefault("gameLayerList", None)
        vars(self).setdefault("gameLayerDestroyedList", None)
        vars(self).setdefault("behaviorList", None)
        vars(self).setdefault("rectangleArrayOfArrays", None)
        vars(self).setdefault("linkedGDGameLayerList", None)
        vars(self).setdefault("tileSurfaces", None)
        vars(self).setdefault("spriteMask", None)
        vars(self).setdefault("maskSource", False)
        vars(self).setdefault("assignment", 0)
        vars(self).setdefault("maskAssignment", 0)
        vars(self).setdefault("bitmapText", None)
        vars(self).setdefault("rectanglePath", None)
        vars(self).setdefault("strokeSurface", None)
        vars(self).setdefault("abilities", None)
        vars(self).setdefault("score_field", 0.0)
        vars(self).setdefault("viewControl", None)
        vars(self).setdefault("field", None)
        vars(self).setdefault("fieldMask", None)
        vars(self).setdefault("barMaximum", 0)
        vars(self).setdefault("barValue_field", 0.0)
        vars(self).setdefault("scrollView", None)
        vars(self).setdefault("buttonEffect", None)
        vars(self).setdefault("styledText", None)
        vars(self).setdefault("pathOverlay", None)
        vars(self).setdefault("emitters", None)
        vars(self).setdefault("tiledImage", False)
        vars(self).setdefault("mirrored", False)
        vars(self).setdefault("unitWidth", 0)
        vars(self).setdefault("fullWidth", 0)
        vars(self).setdefault("panelMargins", None)
        vars(self).setdefault("panelTiled", False)
        vars(self).setdefault("textureOffsetX", 0.0)
        vars(self).setdefault("textureOffsetY", 0.0)
        vars(self).setdefault("worldImage", None)
        vars(self).setdefault("recolorizer", None)
        vars(self).setdefault("skeleton", None)
        vars(self).setdefault("tiledScene", None)
        vars(self).setdefault("grid", None)
        vars(self).setdefault("pathFrame_field", False)
        vars(self).setdefault("pathOriginX", 0.0)
        vars(self).setdefault("pathOriginY", 0.0)
        vars(self).setdefault("hasPathBox_field", False)
        vars(self).setdefault("pathLeft", 0.0)
        vars(self).setdefault("pathTop", 0.0)
        vars(self).setdefault("pathRight", 0.0)
        vars(self).setdefault("pathBottom", 0.0)
        vars(self).setdefault("sliderAngle", 0)
        vars(self).setdefault("viewOriginX", 0)
        vars(self).setdefault("renderView", None)
        vars(self).setdefault("lightMap", None)
        vars(self).setdefault("selector", None)
        vars(self).setdefault("minimap", None)
        vars(self).setdefault("chatBubble", None)
        vars(self).setdefault("viewOriginY", 0)
        vars(self).setdefault("viewZoom", 0.0)
        vars(self).setdefault("spriteRasterWidth", 0)
        vars(self).setdefault("spriteRasterHeight", 0)
        vars(self).setdefault("projectWidth", False)
        vars(self).setdefault("titleMenu", None)
        vars(self).setdefault("upgradePicker", None)
        vars(self).setdefault("gamepadTester", None)
        vars(self).setdefault("weaponHud", None)
        vars(self).setdefault("characterSelector", None)
        vars(self).setdefault("questPanel", None)
        vars(self).setdefault("gameOverDialog", None)
        vars(self).setdefault("dialogueBox", None)
        vars(self).setdefault("transition", None)
        vars(self).setdefault("dialog", None)
        vars(self).setdefault("shop", None)
        vars(self).setdefault("floatingLabel", None)
        vars(self).setdefault("sceneLayerVisible", False)
        vars(self).setdefault("gdObject", None)
        vars(self).setdefault("primitiveDrawing", None)
        vars(self).setdefault("scalableProcessor", None)
        vars(self).setdefault("moveProcessor", None)
        vars(self).setdefault("processor", None)
        vars(self).setdefault("velocityBehavior", None)
        vars(self).setdefault("centeredTextBox", False)
        vars(self).setdefault("textChangeListener", None)
        vars(self).setdefault("placementX", 0)
        vars(self).setdefault("placementY", 0)
        vars(self).setdefault("hasPlacement", False)
        vars(self).setdefault("timedAnimation", 0)
        vars(self).setdefault("animationPaused", False)
        vars(self).setdefault("pausedFrame", 0)
        vars(self).setdefault("singleFrameElapsed", 0)
        vars(self).setdefault("singleFrameDuration", 0)
        vars(self).setdefault("textEntryActive", False)
        vars(self).setdefault("textEntryValue", None)

    def _init_fields(self) -> None:
        from org.allbinary.game.canvas.GDPathMotion import GDPathMotion
        from org.allbinary.game.canvas.GDTitleMenu import GDTitleMenu
        from org.allbinary.game.canvas.GDUpgradePicker import GDUpgradePicker
        from org.allbinary.game.canvas.GDGamepadTester import GDGamepadTester
        from org.allbinary.game.canvas.GDWeaponHud import GDWeaponHud
        from org.allbinary.game.canvas.GDCharacterSelector import GDCharacterSelector
        from org.allbinary.game.canvas.GDQuestUI import GDQuestUI
        from org.allbinary.game.canvas.GDGameOverDialog import GDGameOverDialog
        from org.allbinary.game.canvas.GDDialogueBox import GDDialogueBox
        from org.allbinary.game.canvas.GDFlashTransition import GDFlashTransition
        from org.allbinary.game.canvas.GDRecolorizer import GDRecolorizer
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDShopDialog import GDShopDialog
        from org.allbinary.animation.NullIndexedAnimationFactory import NullIndexedAnimationFactory
        from org.allbinary.game.physics.velocity.DragVelocityBehavior import DragVelocityBehavior
        from org.allbinary.logic.math.ScaleFactorFactory import ScaleFactorFactory
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.math.FrameUtil import FrameUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.frameUtil: FrameUtil = FrameUtil.getInstance()
        self.scaleFactorFactory: ScaleFactorFactory = ScaleFactorFactory.getInstance()
        self.SCALE_FACTOR: int = self.scaleFactorFactory.DEFAULT_SCALE_FACTOR
        self.SCALE_FACTOR2: int = ((((self.SCALE_FACTOR * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.quarterWidth: int = (self.getHalfWidth() >> 1) - 1
        self.quarterHeight: int = (self.getHalfHeight() >> 1) - 1
        if "combatBaseBehaviorP" not in vars(self): self.combatBaseBehaviorP: CombatBaseBehavior = None
        if "initIndexedAnimationInterfaceArrayP" not in vars(self): self.initIndexedAnimationInterfaceArrayP: list[IndexedAnimation] = None
        self.indexedAnimationInterfaceArrayP: list[IndexedAnimation] = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY
        if "resetAnimationBehavior" not in vars(self): self.resetAnimationBehavior: ResetAnimationBehavior = None
        if "velocityInterface" not in vars(self): self.velocityInterface: VelocityProperties = None
        if "realX" not in vars(self): self.realX: int = 0
        if "realY" not in vars(self): self.realY: int = 0
        if "dimensionalBehavior" not in vars(self): self.dimensionalBehavior: GDTwodBehavior = None
        if "gameLayerList" not in vars(self): self.gameLayerList: BasicArrayList = None
        if "gameLayerDestroyedList" not in vars(self): self.gameLayerDestroyedList: BasicArrayList = None
        if "behaviorList" not in vars(self): self.behaviorList: BasicArrayList = None
        if "rectangleArrayOfArrays" not in vars(self): self.rectangleArrayOfArrays: list[list[Rectangle]] = None
        self.linkedGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.tileSurfaces: list[int] = GDGameLayer.NO_TILE_SURFACES
        self.spriteMask: GDGameLayer = self
        if "maskSource" not in vars(self): self.maskSource: bool = False
        if "assignment" not in vars(self): self.assignment: int = 0
        if "maskAssignment" not in vars(self): self.maskAssignment: int = 0
        self.bitmapText: GDBitmapText = GDBitmapText.EMPTY
        self.rectanglePath: GDRectanglePath = GDRectanglePath.EMPTY
        self.strokeSurface: GDStrokeSurface = GDStrokeSurface.EMPTY
        self.abilities: GDAbilityBar = GDAbilityBar.EMPTY
        if "score_field" not in vars(self): self.score_field: float = 0.0
        self.viewControl: GDViewControl = GDViewControl.EMPTY
        self.field: GDMarchingField = GDMarchingField.EMPTY
        self.fieldMask: GDMarchingField = GDMarchingField.EMPTY
        if "barMaximum" not in vars(self): self.barMaximum: int = 0
        if "barValue_field" not in vars(self): self.barValue_field: float = 0.0
        self.scrollView: GDScrollView = GDScrollView.EMPTY
        self.buttonEffect: GDButtonEffect = GDButtonEffect.EMPTY
        self.styledText: GDRichText = GDRichText.NONE
        self.pathOverlay: GDPathMotion = GDPathMotion.EMPTY
        self.emitters: list[GDParticleEmitter] = GDGameLayer.NO_EMITTERS
        if "tiledImage" not in vars(self): self.tiledImage: bool = False
        if "mirrored" not in vars(self): self.mirrored: bool = False
        if "unitWidth" not in vars(self): self.unitWidth: int = 0
        if "fullWidth" not in vars(self): self.fullWidth: int = 0
        self.panelMargins: list[int] = [0] * (0)
        if "panelTiled" not in vars(self): self.panelTiled: bool = False
        if "textureOffsetX" not in vars(self): self.textureOffsetX: float = 0.0
        if "textureOffsetY" not in vars(self): self.textureOffsetY: float = 0.0
        self.worldImage: list[GDWorldImage] = GDGameLayer.NO_WORLD_IMAGE
        self.recolorizer: GDRecolorizer = GDRecolorizer.EMPTY
        self.skeleton: GDSkeletalSprite = GDSkeletalSprite.EMPTY
        self.tiledScene: GDTiledScene = GDTiledScene.EMPTY
        self.grid: GDMutableGrid = GDMutableGrid.EMPTY
        if "pathFrame_field" not in vars(self): self.pathFrame_field: bool = False
        if "pathOriginX" not in vars(self): self.pathOriginX: float = 0.0
        if "pathOriginY" not in vars(self): self.pathOriginY: float = 0.0
        if "hasPathBox_field" not in vars(self): self.hasPathBox_field: bool = False
        if "pathLeft" not in vars(self): self.pathLeft: float = 0.0
        if "pathTop" not in vars(self): self.pathTop: float = 0.0
        if "pathRight" not in vars(self): self.pathRight: float = 0.0
        if "pathBottom" not in vars(self): self.pathBottom: float = 0.0
        if "sliderAngle" not in vars(self): self.sliderAngle: int = 0
        if "viewOriginX" not in vars(self): self.viewOriginX: int = 0
        self.renderView: GDRenderView = GDRenderView.EMPTY
        self.lightMap: GDLightMap = GDLightMap.NONE
        self.selector: GDLevelSelector = GDLevelSelector.NONE
        self.minimap: GDMinimap = GDMinimap.NONE
        self.chatBubble: GDChatBubble = GDChatBubble.NONE
        if "viewOriginY" not in vars(self): self.viewOriginY: int = 0
        self.viewZoom: float = 1.0
        if "spriteRasterWidth" not in vars(self): self.spriteRasterWidth: int = 0
        if "spriteRasterHeight" not in vars(self): self.spriteRasterHeight: int = 0
        if "projectWidth" not in vars(self): self.projectWidth: bool = False
        self.titleMenu: GDTitleMenu = GDTitleMenu.EMPTY
        self.upgradePicker: GDUpgradePicker = GDUpgradePicker.EMPTY
        self.gamepadTester: list[GDGamepadTester] = GDGamepadTester.NONE
        self.weaponHud: GDWeaponHud = GDWeaponHud.EMPTY
        self.characterSelector: GDCharacterSelector = GDCharacterSelector.EMPTY
        self.questPanel: Panel = GDQuestUI.Panel.EMPTY
        self.gameOverDialog: GDGameOverDialog = GDGameOverDialog.EMPTY
        self.dialogueBox: GDDialogueBox = GDDialogueBox.EMPTY
        self.transition: list[GDFlashTransition] = GDFlashTransition.NONE
        self.dialog: GDSettingsDialog = GDSettingsDialog.EMPTY
        self.shop: GDShopDialog = GDShopDialog.EMPTY
        self.floatingLabel: str = ""
        self.sceneLayerVisible: bool = True
        if "gdObject" not in vars(self): self.gdObject: GDObject = None
        if "primitiveDrawing" not in vars(self): self.primitiveDrawing: Animation = None
        self.scalableProcessor: ScalableBaseProcessor = ScalableBaseProcessor.getInstance()
        self.moveProcessor: Processor = java_new_inner(self, GDGameLayer.MoveProcessor, self)
        self.processor: Processor = self.moveProcessor
        self.velocityBehavior: VelocityBehaviorBase = DragVelocityBehavior.instance
        if "centeredTextBox" not in vars(self): self.centeredTextBox: bool = False
        self.textChangeListener: TextChangeListener = java_new_inner(self, GDGameLayer.GDTextChangeListener, self)
        if "placementX" not in vars(self): self.placementX: int = 0
        if "placementY" not in vars(self): self.placementY: int = 0
        if "hasPlacement" not in vars(self): self.hasPlacement: bool = False
        self.timedAnimation: int = -1
        if "animationPaused" not in vars(self): self.animationPaused: bool = False
        if "pausedFrame" not in vars(self): self.pausedFrame: int = 0
        if "singleFrameElapsed" not in vars(self): self.singleFrameElapsed: int = 0
        if "singleFrameDuration" not in vars(self): self.singleFrameDuration: int = 0
        if "textEntryActive" not in vars(self): self.textEntryActive: bool = False
        self.textEntryValue: str = ""
    

    def clipToSprite(self, source: GDGameLayer, anchorX: float, anchorY: float) -> None:
        if source is self:
            return
        self.spriteMask = source
        self.maskAssignment = source.assignment
        source.maskSource = True
        source.gdObject.maskAnchorX = anchorX
        source.gdObject.maskAnchorY = anchorY
    

    def initPathDrawing_j4(self, absolute: bool, fill: int, outline: int, thickness: int) -> None:
        self.initPathDrawing(absolute, fill, outline, thickness, True)
    

    def initPathDrawing_j5(self, absolute: bool, fill: int, outline: int, thickness: int, clearBetweenFrames: bool) -> None:
        from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
        drawing: GDPrimitiveDrawing = GDPrimitiveDrawing()
        drawing.clearBetweenFrames = clearBetweenFrames
        drawing.absolute = absolute
        drawing.color(True, fill)
        drawing.color(False, outline)
        drawing.outlineSize = thickness
        self.primitiveDrawing = drawing

    def initPathDrawing(self, *args):
        implementation = __class__.__dict__.get("initPathDrawing_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().initPathDrawing(*args)
    

    def initRectanglePath(self, width: float, height: float, horizontal: float, vertical: float, clockwise: bool, corner: str, easing: str) -> None:
        from org.allbinary.game.layer.GDRectanglePath import GDRectanglePath
        self.rectanglePath = GDRectanglePath(self, width, height, horizontal, vertical, clockwise, corner, easing)
    

    # throws Exception
    @staticmethod
    def rectangleCoordinate(owners: BasicArrayList, property: str) -> int:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        if owners.size() == 0:
            return 0
        owner: GDGameLayer = owners.get(0)
        return int(java_round(owner.rectanglePath.value(property)))
    

    # throws Exception
    def initAbilityBar(self, atlas: str, names: str, width: int, height: int, x: int, y: int, size: int, spacing: int, vertical: bool, keys: bool) -> None:
        from org.allbinary.game.layer.GDAbilityBar import GDAbilityBar
        self.abilities = GDAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys)
        self.gdObject.updateSize(width, height)
        self.setWidth(width)
        self.setHeight(height)
    

    def control(self) -> GDViewControl:
        from org.allbinary.game.layer.GDViewControl import GDViewControl
        from org.allbinary.game.layer.GDViewControl import GDViewControl
        if self.viewControl is GDViewControl.EMPTY:
            self.viewControl = GDViewControl()
        return self.viewControl
    

    def initField(self, width: int, height: int, cellWidth: int, cellHeight: int) -> None:
        from org.allbinary.game.layer.GDMarchingField import GDMarchingField
        self.field = GDMarchingField(width, height, cellWidth, cellHeight)
    

    # throws Exception
    def initResourceBar(self, maximum: int, value: float) -> None:
        self.barMaximum = maximum
        self.setBarValue(value)
    

    def barValue(self) -> float:
        return self.barValue_field
    

    # throws Exception
    def setBarValue(self, value: float) -> None:
        self.barValue_field = java_fmax(0, java_fmin(value, self.barMaximum))
        frame: int = (_jw if (_jw := java_round(self.barValue_field)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if self.gdObject.setAnimationByIndex(frame):
            self.resetAnimation()
    

    def score(self) -> float:
        return self.score_field
    

    def setScore(self, value: float) -> None:
        self.score_field = value
        self.bitmapText.setText("@" + java_str(((str(java_d2l(value)) if value == float(java_d2l(value)) else java_double_str(value)))))
    

    # throws Exception
    def initScore(self, asset: str, metrics: str, width: int, height: int, rgb: int, value: float) -> None:
        self.initBitmapText(asset, metrics, 1.0, 0, 0xffffff, "")
        self.bitmapText.colorGlyphs("0123456789-.", rgb)
        self.gdObject.updateSize(width, height)
        self.setWidth(width)
        self.setHeight(height)
        self.setScore(value)
    

    # throws Exception
    def initScrollView(self, asset: str, width: int, height: int, track: int, thumb: int) -> None:
        from org.allbinary.game.layer.GDScrollView import GDScrollView
        self.scrollView = GDScrollView(asset, width, height, track, thumb)
        self.gdObject.updateSize(width, height)
        self.setWidth(width)
        self.setHeight(height)
    

    def textStyle(self) -> GDRichText:
        from org.allbinary.game.layer.GDRichText import GDRichText
        from org.allbinary.game.layer.GDRichText import GDRichText
        if self.styledText is GDRichText.NONE:
            self.styledText = GDRichText()
        return self.styledText
    

    def setTextGeometry(self, width: int, height: int) -> None:
        self.gdObject.updateSize(width, height)
        self.setWidth(width)
        self.setHeight(height)
    

    # throws Exception
    def initBitmapText(self, image: str, metrics: str, scale: float, wrap: int, tint: int, initial: str) -> None:
        from org.allbinary.game.layer.GDBitmapText import GDBitmapText
        from org.allbinary.game.layer.GDBitmapText import GDBitmapText
        if self.bitmapText is GDBitmapText.EMPTY:
            self.bitmapText = GDBitmapText(image, metrics, scale, wrap, tint, initial)
    

    # throws Exception
    def reflect(self, source: GDGameLayer, x: int, y: int, opacity: int) -> None:
        from org.allbinary.game.layout.GDObject import GDObject
        self.mirrored = True
        original: GDObject = source.gdObject
        self.gdObject.zOrder = (_jw if (_jw := original.zOrder - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.setPosition(x, y, self.gdObject.zOrder)
        setattr(self.gdObject, "opacity", float(max(0, min(255, opacity))))
        self.gdObject.scaleX = original.scaleX
        if original.animation < len(self.initIndexedAnimationInterfaceArrayP):
            self.gdObject.animation = original.animation
            self.initIndexedAnimationInterfaceArrayP[original.animation].setFrame(source.initIndexedAnimationInterfaceArrayP[original.animation].getFrame())
        self.gdObject.setAngle(((int(-original.Angle()) + 32768) % 65536 - 32768), self)
        self.updateGDObject(0)
    

    def configureUnits(self, unitWidth: int, width: int, height: int) -> None:
        if self.unitWidth == 0:
            self.unitWidth = unitWidth
            self.fullWidth = width
            self.gdObject.updateSize(width, height)
    

    def setUnits(self, value: float) -> None:
        if self.unitWidth > 0:
            self.gdObject.updateSize(java_d2i(java_fmax(0, java_fmin(self.fullWidth, value * float(self.unitWidth)))), self.gdObject.height)
    

    def configurePanel(self, left: int, top: int, right: int, bottom: int, tiled: bool) -> None:
        if len(self.panelMargins) == 0:
            self.panelMargins = [left, top, right, bottom]
            self.panelTiled = tiled
    

    # throws Exception
    def initGrid(self, image: str, atlas: str, columns: int, rows: int, size: int, cells: str, solid: str) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        from org.allbinary.game.layer.GDMutableGrid import GDMutableGrid
        self.worldImage = [GDWorldImage(image)]
        self.grid = GDMutableGrid(self, atlas, columns, rows, size, cells, solid)
    

    # throws Exception
    def initTiledScene(self, image: str, map: str, mode: str, index: int, fps: float, speed: float) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        from org.allbinary.game.layer.GDTiledScene import GDTiledScene
        self.worldImage = [GDWorldImage(image)]
        self.tiledScene = GDTiledScene(map, mode, index, fps, speed)
    

    def pathBox(self, x1: int, y1: int, x2: int, y2: int) -> None:
        sx: float = abs(self.gdObject.scaleX)
        sy: float = abs(self.gdObject.scaleY)
        self.pathLeft = (float(min(x1, x2)) - self.pathOriginX) * sx
        self.pathTop = (float(min(y1, y2)) - self.pathOriginY) * sy
        self.pathRight = (float(max(x1, x2)) - self.pathOriginX) * sx
        self.pathBottom = (float(max(y1, y2)) - self.pathOriginY) * sy
        self.hasPathBox_field = True
    

    def hasPathBox(self) -> bool:
        return self.hasPathBox_field and self.gdObject.Angle() == 0
    

    def pathContact(self, other: GDGameLayer) -> bool:
        return self.getXP() + self.pathRight >= other.getXP() + other.pathLeft and other.getXP() + other.pathRight >= self.getXP() + self.pathLeft and self.getYP() + self.pathBottom >= other.getYP() + other.pathTop and other.getYP() + other.pathBottom >= self.getYP() + self.pathTop
    

    def hasPathOrigin(self) -> bool:
        return self.pathFrame_field and (self.pathOriginX != 0.0 or self.pathOriginY != 0.0)
    

    def spriteOriginX(self) -> int:
        return (_jw if (_jw := java_round(self.pathOriginX * abs(self.gdObject.scaleX))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def spriteOriginY(self) -> int:
        return (_jw if (_jw := java_round(self.pathOriginY * abs(self.gdObject.scaleY))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def pathContains(self, x: int, y: int) -> bool:
        sx: float = abs(self.gdObject.scaleX)
        sy: float = abs(self.gdObject.scaleY)
        dx: float = x - self.getXP() + self.pathOriginX * sx
        dy: float = y - self.getYP() + self.pathOriginY * sy
        return dx >= 0.0 and dx < float(self.gdObject.width) * sx and dy >= 0.0 and dy < float(self.gdObject.height) * sy
    

    def pathFrame(self, frame: list[GDWorldImage], originX: float, originY: float) -> None:
        self.hasPathBox_field = False
        self.worldImage = frame
        self.pathFrame_field = True
        self.pathOriginX = originX
        self.pathOriginY = originY
    

    def setSliderAngle(self, angle: int) -> None:
        from org.allbinary.game.layer.GDCameraProjection import GDCameraProjection
        self.sliderAngle = (angle if GDCameraProjection.getInstance().supportsSliderRotation() else 0)
    

    def sliderCoordinate(self, x: int, y: int, horizontal: bool) -> int:
        if self.sliderAngle == 0:
            return (x if horizontal else y)
        centerX: float = (self.getXP() + self.getX2()) * 0.5
        centerY: float = (self.getYP() + self.getY2()) * 0.5
        angle: float = math.radians(self.sliderAngle)
        dx: float = float(x) - centerX
        dy: float = float(y) - centerY
        return (_jw if (_jw := java_round((centerX + dx * math.cos(angle) + dy * math.sin(angle) if horizontal else centerY - dx * math.sin(angle) + dy * math.cos(angle)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    # throws Exception
    def initSelector(self, resource: str, total: int, unlocked: int, showStars: bool, positions: list[int]) -> None:
        from org.allbinary.game.layer.GDLevelSelector import GDLevelSelector
        from org.allbinary.game.layer.GDLevelSelector import GDLevelSelector
        if self.selector is GDLevelSelector.NONE:
            self.selector = GDLevelSelector(resource, total, unlocked, showStars, positions)
    

    def beginMap(self, follow: bool, round: bool, rotate: bool, padding: float, range: float, speed: float, left: float, top: float, areaWidth: float, areaHeight: float, shiftX: int, shiftY: int, elapsed: long) -> None:
        from org.allbinary.game.layer.GDMinimap import GDMinimap
        from org.allbinary.game.layer.GDMinimap import GDMinimap
        if self.minimap is GDMinimap.NONE:
            self.minimap = GDMinimap()
        self.minimap.begin(self, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
    

    def configureCharacterSelector(self, labels: list[str], bounds: list[int], animations: list[list[str]]) -> None:
        from org.allbinary.game.canvas.GDCharacterSelector import GDCharacterSelector
        self.gdObject.updateSize(bounds[0], bounds[1])
        self.updateSize()
        self.characterSelector = GDCharacterSelector(labels, bounds, animations)
    

    def configureWeaponHud(self, width: int, height: int, hotkeys: bool) -> None:
        from org.allbinary.game.canvas.GDWeaponHud import GDWeaponHud
        self.gdObject.width = width
        self.gdObject.height = height
        self.weaponHud = GDWeaponHud(width, height, hotkeys)
    

    def configureUpgradePicker(self, title: str, subtitle: str, rerollText: str, rerolls: int, spacing: int, pause: bool, darken: bool, escape: bool) -> None:
        from org.allbinary.game.canvas.GDUpgradePicker import GDUpgradePicker
        self.upgradePicker = GDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
    

    def configureCenteredText(self, width: int, height: int) -> None:
        self.centeredTextBox = True
        self.gdObject.width = width
        self.gdObject.height = height
        self.updateSize()
    

    def hitTop(self) -> int:
        return self.getYP() - ((java_idiv(self.gdObject.height, 2) if self.centeredTextBox else 0))
    

    def hitBottom(self) -> int:
        return self.getY2() - ((java_idiv(self.gdObject.height, 2) if self.centeredTextBox else 0))
    

    # throws Exception
    def configureTextBackdrop(self, resource: str) -> None:
        from org.allbinary.game.layer.GDCameraProjection import GDCameraProjection
        GDCameraProjection.getInstance().textBackdrop(self, resource)
    

    def __init__(self, primitiveDrawing: Animation, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, behaviorList: BasicArrayList, velocityInterface: VelocityProperties, remoteInfo: RemoteInfo, groupInterface: list[Group], gdName: str, animationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface], proceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface], layerInfo: Rectangle, rectangleArrayOfArrays: list[list[Rectangle]], viewPosition: ViewPosition, gdObject: GDObject, animationBehavior: GDAnimationBehaviorBase, rotationAdjustment: bool) -> None:
        __class__._java_defaults(self)
        from org.allbinary.game.layer.GDCameraProjection import GDCameraProjection
        from org.allbinary.game.layer.ResetAnimationBehavior import ResetAnimationBehavior
        from org.allbinary.game.layer.ResetRotationAnimationBehavior import ResetRotationAnimationBehavior
        from org.allbinary.game.layer.GDTwodBehavior import GDTwodBehavior
        from org.allbinary.game.layer.GDThreedBehavior import GDThreedBehavior
        from org.allbinary.AndroidUtil import AndroidUtil
        from javax.microedition.lcdui.NullGraphics import NullGraphics
        from org.allbinary.animation.Animation import Animation
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        from org.allbinary.animation.RotationAnimation import RotationAnimation
        from org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory import CustomTextBoxIndexedAnimationFactory
        from org.allbinary.game.combat.CombatBaseBehavior import CombatBaseBehavior
        from org.allbinary.game.combat.damage.DamageableBaseBehavior import DamageableBaseBehavior
        from org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior import GDDestroyableSimpleBehavior
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.game.identification.Group import Group
        from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
        from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.media.ScaleProperties import ScaleProperties
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.view.ViewPosition import ViewPosition
        super().__init__(remoteInfo, groupInterface, gdName, layerInfo, viewPosition)
        __class__._init_fields(self)
        self.primitiveDrawing = primitiveDrawing
        self.gameLayerList = gameLayerList
        self.gameLayerDestroyedList = gameLayerDestroyedList
        self.behaviorList = behaviorList
        self.gdObject = gdObject
        self.animationPaused = False
        self.projectWidth = False
        self.velocityInterface = velocityInterface
        self.initPositionXYZ(self.gdObject.xP, self.gdObject.yP, self.gdObject.zOrder)
        self.initPosition()
        self.worldImage = gdObject.sharedFrame
        factories: list[AnimationInterfaceFactoryInterface] = (animationInterfaceFactoryInterfaceArray if len(self.worldImage) == 0 else GDGameLayer.SHARED_FRAME_FACTORY)
        size: int = len(factories)
        spriteProjection: GDCameraProjection = GDCameraProjection.getInstance()
        rasterLimit: int = (GDGameLayer.MAX_ANDROID_SPRITE_EDGE if java_predicate(AndroidUtil, "isAndroid") else 2147483647)
        targetWidth: int = self.gdObject.Width(NullGraphics.NULL_GRAPHICS)
        targetHeight: int = self.gdObject.Height(NullGraphics.NULL_GRAPHICS)
        longestSide: int = max(targetWidth, targetHeight)
        if longestSide > rasterLimit and targetWidth > 0 and targetHeight > 0:
            self.spriteRasterWidth = max(1, (_jw if (_jw := (java_ldiv((_jw if (_jw := targetWidth * rasterLimit) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000), longestSide))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.spriteRasterHeight = max(1, (_jw if (_jw := (java_ldiv((_jw if (_jw := targetHeight * rasterLimit) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000), longestSide))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        else:
            self.spriteRasterWidth = 0
            self.spriteRasterHeight = 0
        for index in range(0, size):
            animationName: str = self.gdObject.getAnimationFromIndex(index)
            scaleProperties: ScaleProperties = ScaleProperties()
            scaleProperties.scaleX = self.gdObject.initScaleX * self.gdObject.customScale
            scaleProperties.scaleY = self.gdObject.initScaleY * self.gdObject.customScale
            scaleProperties.scaleWidth = (self.spriteRasterWidth if self.spriteRasterWidth > 0 else targetWidth)
            scaleProperties.scaleHeight = (self.spriteRasterHeight if self.spriteRasterHeight > 0 else targetHeight)
            if self.spriteRasterWidth == 0 and animationName != StringUtil.getInstance().EMPTY_STRING and animationName.find(GDGameLayer.HACK_ANIMATION_NAME) >= 0:
                scaleProperties.shouldScale = True
            if not (isinstance(factories[index], CustomTextBoxIndexedAnimationFactory)):
                factories[index].setInitialScale(scaleProperties)
        self.initIndexedAnimationInterfaceArrayP = animationBehavior.init(self.gdObject, factories)
        for animation in self.initIndexedAnimationInterfaceArrayP:
            spriteProjection.prepareSprite(animation)
        self.setIndexedAnimationInterfaceArray(self.initIndexedAnimationInterfaceArrayP)
        if self.initIndexedAnimationInterfaceArrayP[0].getSize() >= 90 and rotationAdjustment:
            self.resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance()
        else:
            self.resetAnimationBehavior = ResetAnimationBehavior.getInstance()
        animationBehavior.add(self)
        dimensionalBehavior: GDTwodBehavior = None
        if len(self.initIndexedAnimationInterfaceArrayP) > 0 and java_predicate(self.initIndexedAnimationInterfaceArrayP[0], "isThreed"):
            dimensionalBehavior = GDThreedBehavior(animationBehavior, self.initIndexedAnimationInterfaceArrayP)
        else:
            dimensionalBehavior = GDTwodBehavior(animationBehavior)
        self.dimensionalBehavior = dimensionalBehavior
        self.combatBaseBehaviorP = CombatBaseBehavior(DamageableBaseBehavior.getInstance(), GDDestroyableSimpleBehavior(self))
        self.dimensionalBehavior.reset(self, gdObject)
        self.rectangleArrayOfArrays = rectangleArrayOfArrays
    

    def hasCollisionMask(self) -> bool:
        if self.rectangleArrayOfArrays is not None and len(self.rectangleArrayOfArrays) > 0 and len(self.rectangleArrayOfArrays[0]) > 0:
            return True
        else:
            return False
    

    # throws Exception
    def setGDObject(self, gdObject: GDObject) -> None:
        from org.allbinary.game.layer.GDStrokeSurface import GDStrokeSurface
        from org.allbinary.game.layer.GDSkeletalSprite import GDSkeletalSprite
        from org.allbinary.game.layer.GDSkeletalSprite import GDSkeletalSprite
        from org.allbinary.game.canvas.GDGamepadTester import GDGamepadTester
        from org.allbinary.game.canvas.GDRecolorizer import GDRecolorizer
        from org.allbinary.game.layout.GDObject import GDObject
        self.assignment = self.assignment + 1 if self.assignment != 2147483647 else -2147483648
        self.gamepadTester = GDGamepadTester.NONE
        self.strokeSurface = GDStrokeSurface.EMPTY
        if self.skeleton is not GDSkeletalSprite.EMPTY:
            self.skeleton = GDSkeletalSprite.EMPTY
            self.worldImage = GDGameLayer.NO_WORLD_IMAGE
        self.spriteMask = self
        self.maskSource = False
        size: int = len(self.initIndexedAnimationInterfaceArrayP)
        for index in range(0, size):
            self.resetFrameTime(self.initIndexedAnimationInterfaceArrayP[index])
            self.initIndexedAnimationInterfaceArrayP[index].setFrame(self.frameUtil.getFrameForAngle(((int(0) + 32768) % 65536 - 32768), 1))
        gdObject.angleP = self.gdObject.angleP
        self.dimensionalBehavior.getAnimationBehavior().setAnimationArray(self.initIndexedAnimationInterfaceArrayP)
        self.setIndexedAnimationInterfaceArray(self.initIndexedAnimationInterfaceArrayP)
        self.dimensionalBehavior.reset(self, gdObject)
        self.gdObject = gdObject
        self.animationPaused = False
        self.projectWidth = False
        self.recolorizer = GDRecolorizer.EMPTY
        self.mirrored = False
        self.emitters = GDGameLayer.NO_EMITTERS
        self.initPositionXYZ(self.gdObject.xP, self.gdObject.yP, self.gdObject.zOrder)
        self.initPosition()
        self.setDestroyed(False)
    

    # throws Exception
    def set(self, gl: GL) -> None:
        from javax.microedition.khronos.opengles.GL import GL
        from org.allbinary.image.opengles.OpenGLSurfaceChangedInterface import OpenGLSurfaceChangedInterface
        size: int = len(self.initIndexedAnimationInterfaceArrayP)
        openGLSurfaceChangedInterface: OpenGLSurfaceChangedInterface = None
        for index in range(0, size):
            openGLSurfaceChangedInterface = self.initIndexedAnimationInterfaceArrayP[index]
            openGLSurfaceChangedInterface.set(gl)
    

    def getVelocityProperties(self) -> VelocityProperties:
        from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
        return self.velocityInterface
    

    def setRotation(self, angleAdjustment: int) -> None:
        self.dimensionalBehavior.getAnimationBehavior().setRotation(self, angleAdjustment)
    

    def getInitIndexedAnimationInterfaceArray(self) -> list[IndexedAnimation]:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        return self.initIndexedAnimationInterfaceArrayP
    

    def setIndexedAnimationInterfaceArray(self, animationInterface: list[IndexedAnimation]) -> None:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        self.indexedAnimationInterfaceArrayP = animationInterface
    

    def getIndexedAnimationInterfaceArray(self) -> list[IndexedAnimation]:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        return self.indexedAnimationInterfaceArrayP
    

    def getIndexedAnimationInterface(self) -> IndexedAnimation:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        return self.indexedAnimationInterfaceArrayP[self.gdObject.animation]
    

    def getCombatBaseBehavior(self) -> CombatBaseBehavior:
        from org.allbinary.game.combat.CombatBaseBehavior import CombatBaseBehavior
        return self.combatBaseBehaviorP
    

    # throws Exception
    def damage(self, damage: int, damageType: int) -> None:
        self.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType)
    

    # throws Exception
    def getDamage(self, damageType: int) -> int:
        return self.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType)
    

    # throws Exception
    def isDestroyed(self) -> bool:
        return java_predicate(self.combatBaseBehaviorP.getDestroyableBaseBehavior(), "isDestroyed")
    

    # throws Exception
    def setDestroyed(self, destroyed: bool) -> None:
        self.gameLayerList.remove(self)
        self.gameLayerDestroyedList.add(self)
        self.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed)
    

    def move(self) -> None:
        velocityX: int = self.velocityInterface.getVelocityXBasicDecimalP().getUnscaled()
        velocityY: int = self.velocityInterface.getVelocityYBasicDecimalP().getUnscaled()
        self.realX = (_jw if (_jw := self.realX + velocityX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
        self.realY = (_jw if (_jw := self.realY + velocityY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
        scaleFactorValue: int = self.scaleFactorFactory.DEFAULT_SCALE_VALUE
        x: int = (_jw if (_jw := (java_ldiv(self.realX, scaleFactorValue))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        y: int = (_jw if (_jw := (java_ldiv(self.realY, scaleFactorValue))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        java_super_call(super(), "setPosition", x, y, self.z)
    

    def isMovingX(self) -> int:
        return int((java_divide(self.velocityInterface.getVelocityXBasicDecimalP().getScaled(), self.SCALE_FACTOR)))
    

    def isMovingY(self) -> int:
        return int((java_divide(self.velocityInterface.getVelocityYBasicDecimalP().getScaled(), self.SCALE_FACTOR)))
    

    def setPosition(self, x: int, y: int, z: int) -> None:
        from org.allbinary.logic.math.ScaleFactorFactory import ScaleFactorFactory
        java_super_call(super(), "setPosition", x, y, z)
        scaleFactorValue: int = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE
        self.realX = (_jw if (_jw := x * scaleFactorValue) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.realY = (_jw if (_jw := y * scaleFactorValue) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def AddForceUsingPolarCoordinates_j3_1(self, angle: float, length: float, clearing: float) -> None:
        (getattr(self, "AddForceUsingPolarCoordinates_j3_2", self.AddForceUsingPolarCoordinates) if type(self).__name__ == "GDGameLayer" else self.AddForceUsingPolarCoordinates)(angle, length, clearing)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def AddForceUsingPolarCoordinates_j3_2(self, angle: float, length: float, clearing: float) -> None:
        adjustedAngle: int = ((java_d2i(angle) + 32768) % 65536 - 32768)
        while adjustedAngle > 359:
            adjustedAngle = ((int((_jw if (_jw := adjustedAngle - 360) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 32768) % 65536 - 32768)
        while adjustedAngle < 0:
            adjustedAngle = ((int((_jw if (_jw := adjustedAngle + 360) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 32768) % 65536 - 32768)
        self.gdObject.forceAngle = adjustedAngle
        self.velocityInterface.setVelocityi((_jw if (_jw := java_d2l(length) * self.SCALE_FACTOR2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000), adjustedAngle, 0)
        if clearing == 1.0:
            if self.processor is self.moveProcessor:
                self.processor = java_new_inner(self, GDGameLayer.MoveAndUpdateProcessor, self)

    def AddForceUsingPolarCoordinates(self, *args):
        if len(args) == 3 and True and isinstance(args[0], (int, float)) and not isinstance(args[0], bool) and isinstance(args[1], (int, float)) and not isinstance(args[1], bool) and isinstance(args[2], (int, float)) and not isinstance(args[2], bool):
            return __class__.__dict__["AddForceUsingPolarCoordinates_j3_2"].__get__(self, __class__)(*args)
        if len(args) == 3:
            return __class__.__dict__["AddForceUsingPolarCoordinates_j3_1"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("AddForceUsingPolarCoordinates_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().AddForceUsingPolarCoordinates(*args)
    

    def linearVelocityAngle(self) -> int:
        vx: int = self.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
        vy: int = self.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
        return (_jw if (_jw := java_round(math.degrees(math.atan2(vy, vx)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def StopForce(self) -> None:
        self.velocityInterface.setVelocityi(0, 0, 0)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def AddForce_j2_1(self, x: float, y: float) -> None:
        (getattr(self, "AddForce_j2_2", self.AddForce) if type(self).__name__ == "GDGameLayer" else self.AddForce)((_jw if (_jw := java_round(x)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round(y)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def AddForce_j2_2(self, x: int, y: int) -> None:
        self.velocityInterface.getVelocityXBasicDecimalP().setint((_jw if (_jw := x * self.SCALE_FACTOR2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.velocityInterface.getVelocityYBasicDecimalP().setint((_jw if (_jw := y * self.SCALE_FACTOR2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

    def AddForce(self, *args):
        if len(args) == 2 and True and isinstance(args[0], int) and not isinstance(args[0], bool) and isinstance(args[1], int) and not isinstance(args[1], bool):
            return __class__.__dict__["AddForce_j2_2"].__get__(self, __class__)(*args)
        if len(args) == 2:
            return __class__.__dict__["AddForce_j2_1"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("AddForce_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().AddForce(*args)
    

    def rememberPlacement(self) -> None:
        self.placementX = self.gdObject.xP
        self.placementY = self.gdObject.yP
        self.hasPlacement = True
    

    def restorePlacement(self) -> None:
        from org.allbinary.game.canvas.GDTitleMenu import GDTitleMenu
        from org.allbinary.game.canvas.GDUpgradePicker import GDUpgradePicker
        from org.allbinary.game.canvas.GDCharacterSelector import GDCharacterSelector
        from org.allbinary.game.canvas.GDGameOverDialog import GDGameOverDialog
        from org.allbinary.game.canvas.GDDialogueBox import GDDialogueBox
        from org.allbinary.game.canvas.GDFlashTransition import GDFlashTransition
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDShopDialog import GDShopDialog
        if self.titleMenu is not GDTitleMenu.EMPTY:
            self.titleMenu.reset(self)
        if self.upgradePicker is not GDUpgradePicker.EMPTY:
            self.upgradePicker.reset()
        if self.characterSelector is not GDCharacterSelector.EMPTY:
            self.characterSelector.reset()
        if self.gameOverDialog is not GDGameOverDialog.EMPTY:
            self.gameOverDialog.reset()
        if self.dialogueBox is not GDDialogueBox.EMPTY:
            self.dialogueBox.reset()
        self.transition = GDFlashTransition.NONE
        self.textEntryActive = False
        self.textEntryValue = ""
        if self.dialog is not GDSettingsDialog.EMPTY:
            self.dialog.reset(self)
        if self.shop is not GDShopDialog.EMPTY:
            self.shop.reset(self)
        self.floatingLabel = ""
        if self.hasPlacement:
            (getattr(self.gdObject, "setX_j1_2", self.gdObject.setX) if type(self.gdObject).__name__ == "GDObject" else self.gdObject.setX)(self.placementX)
            (getattr(self.gdObject, "setY_j1_2", self.gdObject.setY) if type(self.gdObject).__name__ == "GDObject" else self.gdObject.setY)(self.placementY)
            self.updatePosition()
    

    def updatePosition(self) -> None:
        self.setPosition(self.gdObject.xP, self.gdObject.yP, self.gdObject.zOrder)
    

    def updateSize(self) -> None:
        self.setWidth(self.gdObject.width)
        self.setHeight(self.gdObject.height)
    

    # throws Exception
    def process(self, timeDelta: long) -> None:
        self.processor.processt(timeDelta)
    

    def updateGDObject(self, timeDelta: long) -> None:
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        (getattr(self.gdObject, "setX_j1_2", self.gdObject.setX) if type(self.gdObject).__name__ == "GDObject" else self.gdObject.setX)(self.x)
        (getattr(self.gdObject, "setY_j1_2", self.gdObject.setY) if type(self.gdObject).__name__ == "GDObject" else self.gdObject.setY)(self.y)
        self.updateRotation(timeDelta)
        opacity: int = java_d2i(self.gdObject.opacity)
        if opacity < 0:
            opacity = 0
        size: int = len(self.initIndexedAnimationInterfaceArrayP)
        for index in range(0, size):
            self.initIndexedAnimationInterfaceArrayP[index].setAlpha(opacity)
            self.scalableProcessor.process(self, self.initIndexedAnimationInterfaceArrayP[index])
            if self.gdObject.basicColor is not BasicColorFactory.getInstance().NULL_COLOR:
                self.initIndexedAnimationInterfaceArrayP[index].changeBasicColor(self.gdObject.basicColor)
    

    # throws Exception
    def hasAnimationEnded(self) -> bool:
        from org.allbinary.game.layer.GDIndividualAnimationBehavior import GDIndividualAnimationBehavior
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        current: IndexedAnimation = self.initIndexedAnimationInterfaceArrayP[self.gdObject.animation]
        return GDIndividualAnimationBehavior.hasAnimationEnded(current)
    

    def resetFrameTime(self, animation: IndexedAnimation) -> None:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        from org.allbinary.animation.IndexedAnimationBehavior import IndexedAnimationBehavior
        if isinstance(animation.getAnimationBehavior(), IndexedAnimationBehavior):
            behavior: IndexedAnimationBehavior = animation.getAnimationBehavior()
            behavior.elapsedTime = 0
    

    def pauseAnimation(self) -> None:
        self.pausedFrame = self.getIndexedAnimationInterface().getFrame()
        self.animationPaused = True
    

    def changeFrame(self, frame: int) -> None:
        self.getIndexedAnimationInterface().setFrame(frame)
        self.pausedFrame = frame
    

    def advanceSingleFrame(self, delta: long, duration: int) -> None:
        if self.timedAnimation != self.gdObject.animation:
            self.timedAnimation = self.gdObject.animation
            self.singleFrameElapsed = 0
        self.singleFrameDuration = duration
        if not (self.animationPaused) and duration >= 0 and self.singleFrameElapsed < duration:
            self.singleFrameElapsed = (_jw if (_jw := self.singleFrameElapsed + java_round(float(delta) * abs(self.gdObject.timeScale))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
    

    # throws Exception
    def singleFrameEnded(self) -> bool:
        if self.timedAnimation != self.gdObject.animation:
            return False
        return self.singleFrameDuration >= 0 and self.singleFrameElapsed >= self.singleFrameDuration
    

    def resetAnimation(self) -> None:
        self.pausedFrame = 0
        self.timedAnimation = -1
        self.resetFrameTime(self.initIndexedAnimationInterfaceArrayP[self.gdObject.animation])
        self.resetAnimationBehavior.resetAnimation(self.indexedAnimationInterfaceArrayP, self.gdObject.animation)
    

    # throws Exception
    def animate(self, timeDelta: long) -> None:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        from org.allbinary.game.layout.GDVideoTimeline import GDVideoTimeline
        self.velocityBehavior.reduce(self.velocityInterface, 30, 100)
        if self.gdObject.video is not GDVideoTimeline.EMPTY:
            clip: GDVideoTimeline = self.gdObject.video
            clip.advance(timeDelta)
            setattr(self.gdObject, "animation", clip.strip())
            self.changeFrame(clip.offset())
        elif self.animationPaused:
            current: IndexedAnimation = self.getIndexedAnimationInterface()
            if current.getFrame() != self.pausedFrame and self.pausedFrame >= 0 and self.pausedFrame < current.getSize():
                current.setFrame(self.pausedFrame)
        else:
            self.dimensionalBehavior.getAnimationBehavior().animate(self.gdObject, self.initIndexedAnimationInterfaceArrayP, timeDelta)
        self.primitiveDrawing.nextFrame()
    

    def updateRotation(self, timeDelta: long) -> None:
        self.dimensionalBehavior.updateRotation(self, timeDelta)
    

    def setScaleWidth(self, value: float) -> None:
        from org.allbinary.game.layer.GDCameraProjection import GDCameraProjection
        from org.allbinary.game.layer.ScalableBaseProcessor import ScalableBaseProcessor
        self.gdObject.scaleX = value
        self.projectWidth = GDCameraProjection.getInstance().supportsWidthScale() and self.scalableProcessor is ScalableBaseProcessor.getInstance()
        if not (self.projectWidth):
            self.setScalable()
            self.updateGDObject(0)
        self.updateSize()
    

    def setScalable(self) -> None:
        from org.allbinary.game.layer.ScalableBaseProcessor import ScalableBaseProcessor
        from org.allbinary.game.layer.ScalableProcessor import ScalableProcessor
        self.projectWidth = False
        if self.scalableProcessor is ScalableBaseProcessor.getInstance():
            size: int = len(self.initIndexedAnimationInterfaceArrayP)
            for index in range(0, size):
                self.initIndexedAnimationInterfaceArrayP[index].setMaxScale(5.0, 5.0)
        self.scalableProcessor = ScalableProcessor.getInstance()
    

    # throws Exception
    def isDestination(self, gdGameLayer: GDGameLayer) -> bool:
        raise RuntimeError()
    

    # throws Exception
    def AnimationFrameCount(self) -> int:
        return self.getIndexedAnimationInterface().getSize()
    

    def paint(self, graphics: Graphics) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        self.paintView(graphics, self.viewOriginX, self.viewOriginY, False)
    

    def paintView(self, graphics: Graphics, originX: int, originY: int, captured: bool) -> None:
        from org.allbinary.game.layer.GDCameraProjection import GDCameraProjection
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.game.layout.GDObject import GDObject
        if self.maskSource:
            return
        source: GDGameLayer = self.spriteMask
        if source is self or not (source.maskSource) or source.assignment != self.maskAssignment:
            self.paintContents(graphics, originX, originY, captured)
            return
        mask: GDObject = source.gdObject
        width: int = java_round(float(mask.width) * abs(mask.scaleX), 32)
        height: int = java_round(float(mask.height) * abs(mask.scaleY), 32)
        if width <= 0 or height <= 0:
            return
        x: int = source.getXP() - ((originX if captured else source.viewOriginX)) - (_jw if (_jw := java_round(float(width) * mask.maskAnchorX)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        y: int = source.getYP() - ((originY if captured else source.viewOriginY)) - (_jw if (_jw := java_round(float(height) * mask.maskAnchorY)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        clipX: int = graphics.getClipX()
        clipY: int = graphics.getClipY()
        clipWidth: int = graphics.getClipWidth()
        clipHeight: int = graphics.getClipHeight()
        projection: GDCameraProjection = GDCameraProjection.getInstance()
        saved: int = projection.clipViewport(graphics, x, y, width, height)
        try:
            self.paintContents(graphics, originX, originY, captured)
        finally:
            projection.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight)
    

    def paintContents(self, graphics: Graphics, originX: int, originY: int, captured: bool) -> None:
        from org.allbinary.game.layer.GDLightMap import GDLightMap
        from org.allbinary.game.layer.GDChatBubble import GDChatBubble
        from org.allbinary.game.layer.GDStrokeSurface import GDStrokeSurface
        from org.allbinary.game.layer.GDRenderView import GDRenderView
        from org.allbinary.game.layer.GDCameraProjection import GDCameraProjection
        from org.allbinary.game.layer.GDMarchingField import GDMarchingField
        from org.allbinary.game.layer.GDMarchingField import GDMarchingField
        from org.allbinary.game.layer.GDViewControl import GDViewControl
        from org.allbinary.game.layer.GDAbilityBar import GDAbilityBar
        from org.allbinary.game.layer.GDButtonEffect import GDButtonEffect
        from org.allbinary.game.layer.GDScrollView import GDScrollView
        from org.allbinary.game.layer.GDRichText import GDRichText
        from org.allbinary.game.layer.GDBitmapText import GDBitmapText
        from org.allbinary.game.layer.GDLevelSelector import GDLevelSelector
        from org.allbinary.game.layer.GDMinimap import GDMinimap
        from org.allbinary.game.layer.GDBitmapText import GDBitmapText
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.AndroidUtil import AndroidUtil
        from org.allbinary.game.canvas.GDPathMotion import GDPathMotion
        from org.allbinary.game.canvas.GDTitleMenu import GDTitleMenu
        from org.allbinary.game.canvas.GDUpgradePicker import GDUpgradePicker
        from org.allbinary.game.canvas.GDWeaponHud import GDWeaponHud
        from org.allbinary.game.canvas.GDCharacterSelector import GDCharacterSelector
        from org.allbinary.game.canvas.GDQuestUI import GDQuestUI
        from org.allbinary.game.canvas.GDGameOverDialog import GDGameOverDialog
        from org.allbinary.game.canvas.GDDialogueBox import GDDialogueBox
        from org.allbinary.game.canvas.GDRecolorizer import GDRecolorizer
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDShopDialog import GDShopDialog
        from org.allbinary.view.ViewPositionBase import ViewPositionBase
        from org.allbinary.animation.text.TextInterface import TextInterface
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        if not (self.sceneLayerVisible):
            return
        if len(self.transition) != 0:
            self.transition[0].paint(graphics)
            return
        if self.lightMap is not GDLightMap.NONE:
            self.lightMap.paint(graphics)
            return
        if self.chatBubble is not GDChatBubble.NONE:
            self.chatBubble.paint(graphics, self)
            return
        try:
            java_super_call(super(), "paintFirst", graphics)
            viewPosition: ViewPositionBase = self.getViewPosition()
            x: int = viewPosition.getX() - originX
            y: int = viewPosition.getY() - originY
            if self.strokeSurface is not GDStrokeSurface.EMPTY:
                self.strokeSurface.paint(graphics, x, y)
                return
            if not (captured) and self.renderView is not GDRenderView.EMPTY and self.renderView.paint(graphics, x, y, self.gdObject.width, self.gdObject.height):
                return
            zoom: float = (1.0 if captured else self.viewZoom)
            projection: GDCameraProjection = GDCameraProjection.getInstance()
            widthScale: float = (abs(self.gdObject.scaleX) if self.projectWidth else 1.0)
            if widthScale == 0.0:
                return
            spriteGraphics: Graphics = (graphics if widthScale == 1.0 else projection.scaleWidth(graphics, widthScale, x))
            if self.mirrored:
                projection.reflect(graphics, zoom, y, self.gdObject.height)
            elif zoom != 1.0:
                projection.transform(graphics, zoom)
            if self.sliderAngle != 0:
                projection.rotateSlider(graphics, zoom, self.sliderAngle, x + java_divide((self.getX2() - self.getXP()), 2), y + java_divide((self.getY2() - self.getYP()), 2))
            palette: GDRecolorizer = self.recolorizer
            fade: bool = self.gdObject.opacity < 255.0 and ((len(self.worldImage) == 0 if palette is GDRecolorizer.EMPTY else self.tiledImage or len(self.panelMargins) > 0))
            previousAlpha: float = (projection.beginOpacity(graphics, java_fmax(0.0, self.gdObject.opacity / 255.0)) if fade else 1.0)
            try:
                if self.field is not GDMarchingField.EMPTY:
                    self.field.paintFill(graphics)
                if self.fieldMask is not GDMarchingField.EMPTY and len(self.worldImage) > 0:
                    self.fieldMask.paint(spriteGraphics, self.worldImage[0], x, y)
                    return
                if len(self.emitters) != 0:
                    self.emitters[0].paint(graphics, x, y)
                    return
                if self.pathOverlay is not GDPathMotion.EMPTY:
                    self.pathOverlay.paint(self, graphics, x, y)
                if self.viewControl is not GDViewControl.EMPTY:
                    self.viewControl.paint(graphics, x, y)
                    return
                if self.dialogueBox is not GDDialogueBox.EMPTY:
                    self.dialogueBox.paint(graphics, x, y, self.gdObject.width, self.gdObject.height)
                    return
                if self.gameOverDialog is not GDGameOverDialog.EMPTY:
                    self.gameOverDialog.paint(graphics, x, y, self.gdObject.width, self.gdObject.height)
                    return
                if self.questPanel != GDQuestUI.Panel.EMPTY:
                    self.questPanel.paint(graphics, x, y)
                    return
                if self.characterSelector is not GDCharacterSelector.EMPTY:
                    self.characterSelector.paint(graphics, x, y)
                    return
                if self.weaponHud is not GDWeaponHud.EMPTY:
                    self.weaponHud.paint(graphics, x, y, int(time.time() * 1000))
                    return
                if len(self.gamepadTester) > 0:
                    self.gamepadTester[0].paint(graphics, self, x, y)
                    return
                if self.upgradePicker is not GDUpgradePicker.EMPTY:
                    self.upgradePicker.paint(graphics, x, y, self.gdObject.width, self.gdObject.height)
                    return
                if self.abilities is not GDAbilityBar.EMPTY:
                    self.abilities.paint(graphics, x, y)
                    return
                if self.buttonEffect is not GDButtonEffect.EMPTY and self.buttonEffect.paint(graphics, x, y):
                    return
                if self.scrollView is not GDScrollView.EMPTY:
                    self.scrollView.paint(graphics, x, y)
                    return
                if self.styledText is not GDRichText.NONE and self.styledText.paint(graphics, self, x, y):
                    self.primitiveDrawing.paintXY(graphics, x, y)
                elif len(self.worldImage) > 0 or palette is not GDRecolorizer.EMPTY:
                    image: GDWorldImage = (self.worldImage[0] if palette is GDRecolorizer.EMPTY else palette.frame(self.gdObject.animation, self.getIndexedAnimationInterface().getFrame()))
                    if self.pathFrame_field:
                        sx: float = abs(self.gdObject.scaleX)
                        sy: float = abs(self.gdObject.scaleY)
                        image.draw(graphics, (_jw if (_jw := x - (_jw if (_jw := java_round(self.pathOriginX * sx)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y - (_jw if (_jw := java_round(self.pathOriginY * sy)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.gdObject.Angle(), java_round(float(self.gdObject.width) * sx, 32), java_round(float(self.gdObject.height) * sy, 32))
                    elif len(self.panelMargins) > 0:
                        image.panel(graphics, x, y, self.gdObject.width, self.gdObject.height, self.panelMargins, self.panelTiled)
                    elif self.tiledImage:
                        image.tile(graphics, x, y, self.gdObject.width, self.gdObject.height, java_d2i(math.floor(self.textureOffsetX)), java_d2i(math.floor(self.textureOffsetY)), java_d2i(self.gdObject.opacity))
                    else:
                        rgb: int = (0xffffff if self.gdObject.basicColor is BasicColorFactory.getInstance().NULL_COLOR else int(self.gdObject.basicColor) & 0xffffff)
                        opacity: int = max(0, min(255, java_d2i(self.gdObject.opacity)))
                        if self.worldImage is self.gdObject.sharedFrame and len(self.worldImage) > 0 and palette is GDRecolorizer.EMPTY and rgb == 0xffffff and opacity == 255 and self.gdObject.Angle() == 0 and self.gdObject.width == image.getSource().getWidth() and self.gdObject.height == image.getSource().getHeight():
                            graphics.drawImage(image.getSource(), x, y, Graphics.LEFT | Graphics.TOP)
                        else:
                            image.draw(graphics, x - self.skeleton.offsetX(self.gdObject.width), y - self.skeleton.offsetY(self.gdObject.height), self.gdObject.Angle(), self.gdObject.width, self.gdObject.height, ((((opacity) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | rgb)
                elif self.bitmapText is GDBitmapText.EMPTY:
                    if self.centeredTextBox:
                        text: TextInterface = self.initIndexedAnimationInterfaceArrayP[0]
                        textX: int = x + java_divide((self.gdObject.width - text.getWidth()), 2)
                        textY: int = y - java_divide(text.getFontHeight(), 2)
                        self.indexedAnimationInterfaceArrayP[self.gdObject.animation].paintXY(spriteGraphics, textX, textY)
                    elif self.spriteRasterWidth > 0:
                        width: int = self.gdObject.width
                        height: int = self.gdObject.height
                        left: int = spriteGraphics.getClipX()
                        top: int = spriteGraphics.getClipY()
                        clipWidth: int = spriteGraphics.getClipWidth()
                        clipHeight: int = spriteGraphics.getClipHeight()
                        saved: int = projection.clipViewport(spriteGraphics, x, y, width, height)
                        try:
                            transformed: bool = projection.viewport(spriteGraphics, x, y, (float(width) / float(self.spriteRasterWidth) if float(self.spriteRasterWidth) else java_fdiv(float(width), float(self.spriteRasterWidth))), (float(height) / float(self.spriteRasterHeight) if float(self.spriteRasterHeight) else java_fdiv(float(height), float(self.spriteRasterHeight))))
                            self.indexedAnimationInterfaceArrayP[self.gdObject.animation].paintXY(spriteGraphics, (0 if transformed else x), (0 if transformed else y))
                        finally:
                            projection.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight)
                    else:
                        self.indexedAnimationInterfaceArrayP[self.gdObject.animation].paintXY(spriteGraphics, x, y)
                    self.primitiveDrawing.paintXY(graphics, x, y)
                elif self.gdObject.opacity > 0.0:
                    self.bitmapText.paint(graphics, x, y)
            finally:
                if fade:
                    projection.endOpacity(graphics, previousAlpha)
                if self.sliderAngle != 0 or self.mirrored or zoom != 1.0:
                    projection.transform(graphics, 1.0)
            if self.titleMenu is not GDTitleMenu.EMPTY:
                self.titleMenu.paint(graphics, x, y)
            if self.dialog is not GDSettingsDialog.EMPTY:
                self.dialog.paint(graphics, x, y)
            if self.shop is not GDShopDialog.EMPTY:
                self.shop.paint(graphics, x, y)
            if not (java_predicate(self.floatingLabel, "isEmpty")):
                GDShopDialog.paintNotice(graphics, x, y, self.floatingLabel)
            if self.selector is not GDLevelSelector.NONE:
                self.selector.paint(graphics, x, y)
            if self.minimap is not GDMinimap.NONE:
                self.minimap.paint(graphics, x, y)
            if not (captured) and not (java_predicate(AndroidUtil, "isAndroid")) and self.bitmapText is GDBitmapText.EMPTY and len(self.worldImage) == 0:
                self.paintDebug(graphics)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "paint", e)
    

    def paintThreed(self, graphics: Graphics) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.view.ViewPositionBase import ViewPositionBase
        if not (self.sceneLayerVisible):
            return
        try:
            viewPosition: ViewPositionBase = self.getViewPosition()
            x: int = viewPosition.getX() - self.viewOriginX
            y: int = viewPosition.getY() - self.viewOriginY
            z: int = viewPosition.getZ()
            self.indexedAnimationInterfaceArrayP[self.gdObject.animation].paintThreedXYZ(graphics, x, y, z)
            self.primitiveDrawing.paintThreedXYZ(graphics, x, y, z)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "paintThreed", e)
    

    def paintPoints(self, graphics: Graphics) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        pass
    

    def paintAngle(self, angle: int, graphics: Graphics) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        adjustedAngle: int = angle
    

    def paintDebug(self, graphics: Graphics) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        if not (self.sceneLayerVisible):
            return
        java_super_call(super(), "paintDebug", graphics)
        self.getCollidableInferface().paint(self, graphics)
    

    def setBasicColor(self, basicColor: BasicColor) -> None:
        from org.allbinary.graphics.color.BasicColor import BasicColor
        self.initIndexedAnimationInterfaceArrayP[0].setBasicColorP(basicColor)
    

    def setBackgroundBasicColor(self, basicColor: BasicColor) -> None:
        from org.allbinary.graphics.color.BasicColor import BasicColor
        self.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP(basicColor)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def setText_j1_1(self, value: int) -> None:
        self.setText(java_str(value))
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def setText_j1_2(self, text: str) -> None:
        from org.allbinary.animation.text.TextInterface import TextInterface
        textInterface: TextInterface = (self.initIndexedAnimationInterfaceArrayP[0])
        if text is None:
            textInterface.setTextWithOnMeasure(self.stringUtil.EMPTY_STRING, self.textChangeListener)
        else:
            textInterface.setTextWithOnMeasure(text, self.textChangeListener)

    def setText(self, *args):
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["setText_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["setText_j1_2"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("setText_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().setText(*args)
    

    def onMeasure(self) -> None:
        raise RuntimeError()
    

    def Text(self) -> str:
        from org.allbinary.animation.text.TextInterface import TextInterface
        if self.textEntryActive:
            return self.textEntryValue
        textInterface: TextInterface = (self.initIndexedAnimationInterfaceArrayP[0])
        return textInterface.getText()
    

    def getDimensionalBehavior(self) -> GDTwodBehavior:
        return self.dimensionalBehavior
    

    def setValue(self, value: int) -> None:
        raise RuntimeError()
    

    def Value(self) -> int:
        raise RuntimeError()
    

    def toStringAppend(self, stringBuffer: StringMaker) -> None:
        from org.allbinary.logic.string.StringMaker import StringMaker
        java_super_call(super(), "toStringAppend", stringBuffer)
        if self.dimensionalBehavior is not None:
            self.dimensionalBehavior.getAnimationBehavior().toString(self.gdObject, stringBuffer)
        stringBuffer.append(str(self.gdObject))
    

    def toString(self) -> str:
        from org.allbinary.logic.string.StringMaker import StringMaker
        stringBuffer: StringMaker = StringMaker()
        self.toStringAppend(stringBuffer)
        return str(stringBuffer)

    def __str__(self) -> str:
        return self.toString()
# from javax.microedition.khronos.opengles.GL import GL
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.game.canvas.GDPathMotion import GDPathMotion
# from org.allbinary.game.canvas.GDTitleMenu import GDTitleMenu
# from org.allbinary.game.canvas.GDUpgradePicker import GDUpgradePicker
# from org.allbinary.game.canvas.GDGamepadTester import GDGamepadTester
# from org.allbinary.game.canvas.GDWeaponHud import GDWeaponHud
# from org.allbinary.game.canvas.GDCharacterSelector import GDCharacterSelector
# from org.allbinary.game.canvas.GDQuestUI import GDQuestUI
# from org.allbinary.game.canvas.GDGameOverDialog import GDGameOverDialog
# from org.allbinary.game.canvas.GDDialogueBox import GDDialogueBox
# from org.allbinary.game.canvas.GDFlashTransition import GDFlashTransition
# from org.allbinary.game.canvas.GDRecolorizer import GDRecolorizer
# from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
# from org.allbinary.game.canvas.GDShopDialog import GDShopDialog
# from javax.microedition.lcdui.NullGraphics import NullGraphics
# from org.allbinary.animation.Animation import Animation
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
# from org.allbinary.animation.IndexedAnimation import IndexedAnimation
# from org.allbinary.animation.IndexedAnimationBehavior import IndexedAnimationBehavior
# from org.allbinary.animation.NullIndexedAnimationFactory import NullIndexedAnimationFactory
# from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
# from org.allbinary.animation.RotationAnimation import RotationAnimation
# from org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory import CustomTextBoxIndexedAnimationFactory
# from org.allbinary.game.combat.CombatBaseBehavior import CombatBaseBehavior
# from org.allbinary.game.combat.damage.DamageableBaseBehavior import DamageableBaseBehavior
# from org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior import GDDestroyableSimpleBehavior
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layout.GDVideoTimeline import GDVideoTimeline
# from org.allbinary.game.identification.Group import Group
# from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
# from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
# from org.allbinary.game.physics.velocity.DragVelocityBehavior import DragVelocityBehavior
# from org.allbinary.game.physics.velocity.VelocityBehaviorBase import VelocityBehaviorBase
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.image.opengles.OpenGLSurfaceChangedInterface import OpenGLSurfaceChangedInterface
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.math.ScaleFactorFactory import ScaleFactorFactory
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.math.FrameUtil import FrameUtil
# from org.allbinary.media.ScaleProperties import ScaleProperties
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.view.ViewPosition import ViewPosition
# from org.allbinary.view.ViewPositionBase import ViewPositionBase
# from org.allbinary.animation.text.TextInterface import TextInterface
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
from org.allbinary.game.layer.GDBitmapText import GDBitmapText
from org.allbinary.game.layer.GDRectanglePath import GDRectanglePath
from org.allbinary.game.layer.GDStrokeSurface import GDStrokeSurface
from org.allbinary.game.layer.GDAbilityBar import GDAbilityBar
from org.allbinary.game.layer.GDViewControl import GDViewControl
from org.allbinary.game.layer.GDMarchingField import GDMarchingField
from org.allbinary.game.layer.GDScrollView import GDScrollView
from org.allbinary.game.layer.GDButtonEffect import GDButtonEffect
from org.allbinary.game.layer.GDRichText import GDRichText
from org.allbinary.game.layer.GDSkeletalSprite import GDSkeletalSprite
from org.allbinary.game.layer.GDTiledScene import GDTiledScene
from org.allbinary.game.layer.GDMutableGrid import GDMutableGrid
from org.allbinary.game.layer.GDRenderView import GDRenderView
from org.allbinary.game.layer.GDLightMap import GDLightMap
from org.allbinary.game.layer.GDLevelSelector import GDLevelSelector
from org.allbinary.game.layer.GDMinimap import GDMinimap
from org.allbinary.game.layer.GDChatBubble import GDChatBubble
from org.allbinary.game.layer.ScalableBaseProcessor import ScalableBaseProcessor


def _GDGameLayer_SHARED_FRAME_FACTORY() -> object:
    from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
    from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
    return [NullRotationAnimationFactory.getFactoryInstance()]

lazy_static(GDGameLayer, "SHARED_FRAME_FACTORY", _GDGameLayer_SHARED_FRAME_FACTORY)

