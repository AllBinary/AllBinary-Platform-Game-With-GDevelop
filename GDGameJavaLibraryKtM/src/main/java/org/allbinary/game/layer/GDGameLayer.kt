/*
* AllBinary Open License Version 1
* Copyright (c) 2011 AllBinary
*
* By agreeing to this license you and any business entity you represent are
* legally bound to the AllBinary Open License Version 1 legal agreement.
*
* You may obtain the AllBinary Open License Version 1 legal agreement from
* AllBinary or the root directory of AllBinary's AllBinary Platform repository.
*
* Created By: Travis Berthelot
*
 */

/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import org.allbinary.AndroidUtil
import org.allbinary.animation.Animation
import org.allbinary.animation.AnimationBehavior
import org.allbinary.animation.AnimationInterfaceFactoryInterface
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD
import org.allbinary.graphics.color.BasicColor
import org.allbinary.graphics.color.BasicColorFactory
import org.allbinary.logic.math.BasicDecimal
import org.allbinary.game.physics.velocity.BasicVelocityProperties
import org.allbinary.game.collision.CollidableBaseBehavior
import org.allbinary.game.combat.CombatBaseBehavior
import org.allbinary.string.CommonStrings
import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
import org.allbinary.game.combat.damage.DamageableBaseBehavior
import org.allbinary.game.combat.destroy.DestroyableBaseBehavior
import org.allbinary.game.physics.velocity.DragVelocityBehavior
import org.allbinary.math.FrameUtil
import org.allbinary.game.canvas.GDCharacterSelector
import org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior
import org.allbinary.game.canvas.GDDialogueBox
import org.allbinary.game.canvas.GDFlashTransition
import org.allbinary.game.canvas.GDGameOverDialog
import org.allbinary.game.canvas.GDGamepadTester
import org.allbinary.game.layout.GDObject
import org.allbinary.game.canvas.GDPathMotion
import org.allbinary.game.canvas.GDQuestUI
import org.allbinary.game.canvas.GDRecolorizer
import org.allbinary.game.canvas.GDSettingsDialog
import org.allbinary.game.canvas.GDShopDialog
import org.allbinary.game.canvas.GDTitleMenu
import org.allbinary.game.canvas.GDUpgradePicker
import org.allbinary.game.layout.GDVideoTimeline
import org.allbinary.game.canvas.GDWeaponHud
import javax.microedition.khronos.opengles.GL
import javax.microedition.lcdui.Graphics
import org.allbinary.game.identification.Group
import javax.microedition.lcdui.Image
import org.allbinary.animation.IndexedAnimation
import org.allbinary.animation.IndexedAnimationBehavior
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
import javax.microedition.lcdui.NullGraphics
import org.allbinary.animation.NullIndexedAnimationFactory
import org.allbinary.animation.NullRotationAnimationFactory
import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
import org.allbinary.canvas.Processor
import org.allbinary.graphics.Rectangle
import org.allbinary.game.multiplayer.layer.RemoteInfo
import org.allbinary.animation.RotationAnimation
import org.allbinary.logic.math.ScaleFactorFactory
import org.allbinary.media.ScaleProperties
import org.allbinary.logic.string.StringMaker
import org.allbinary.logic.string.StringUtil
import org.allbinary.animation.text.TextChangeListener
import org.allbinary.animation.text.TextInterface
import org.allbinary.game.physics.velocity.VelocityBehaviorBase
import org.allbinary.game.physics.velocity.VelocityProperties
import org.allbinary.view.ViewPosition
import org.allbinary.view.ViewPositionBase

open class GDGameLayer : MultiPlayerGameLayer {
    companion object {
        private val HACK_ANIMATION_NAME: String = "ttack"

        @JvmField val NO_TILE_SURFACES: IntArray = IntArray(0)

        fun rectangleCoordinate(owners: BasicArrayList, property: String): Int {
            if (owners.size() == 0) {
                return 0
            }
            val owner: GDGameLayer = owners.get(0) as GDGameLayer
            return Math.round(owner.rectanglePath.value(property)).toInt()
        }

        private val NO_WORLD_IMAGE: Array<GDWorldImage?> = arrayOfNulls<GDWorldImage>(0)

        private val SHARED_FRAME_FACTORY: Array<AnimationInterfaceFactoryInterface?> = arrayOf<AnimationInterfaceFactoryInterface?>(NullRotationAnimationFactory.getFactoryInstance())

        private val NO_EMITTERS: Array<GDParticleEmitter?> = arrayOfNulls<GDParticleEmitter>(0)

        private val MAX_ANDROID_SPRITE_EDGE: Int = 2048

    }

    @JvmField val stringUtil: StringUtil = StringUtil.getInstance()

    @JvmField val frameUtil: FrameUtil = FrameUtil.getInstance()

    private val scaleFactorFactory: ScaleFactorFactory? = ScaleFactorFactory.getInstance()

    @JvmField val SCALE_FACTOR: Int = this.scaleFactorFactory!!.DEFAULT_SCALE_FACTOR

    @JvmField val SCALE_FACTOR2: Int = this.SCALE_FACTOR * 2

    @JvmField val quarterWidth: Int = (this.getHalfWidth() shr 1) - 1

    @JvmField val quarterHeight: Int = (this.getHalfHeight() shr 1) - 1

    @get:JvmName("combatBaseBehaviorP_get") @set:JvmName("combatBaseBehaviorP_set") lateinit var combatBaseBehaviorP: CombatBaseBehavior

    @get:JvmName("initIndexedAnimationInterfaceArrayP_get") @set:JvmName("initIndexedAnimationInterfaceArrayP_set") lateinit var initIndexedAnimationInterfaceArrayP: Array<IndexedAnimation?>

    @JvmField var indexedAnimationInterfaceArrayP: Array<IndexedAnimation?> = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY

    private var resetAnimationBehavior: ResetAnimationBehavior? = null

    @get:JvmName("velocityInterface_get") @set:JvmName("velocityInterface_set") lateinit var velocityInterface: VelocityProperties

    @JvmField var realX: Long = 0L

    @JvmField var realY: Long = 0L

    private var dimensionalBehavior: GDTwodBehavior? = null

    @get:JvmName("gameLayerList_get") @set:JvmName("gameLayerList_set") lateinit var gameLayerList: BasicArrayList

    @get:JvmName("gameLayerDestroyedList_get") @set:JvmName("gameLayerDestroyedList_set") lateinit var gameLayerDestroyedList: BasicArrayList

    @get:JvmName("behaviorList_get") @set:JvmName("behaviorList_set") lateinit var behaviorList: BasicArrayList

    @get:JvmName("rectangleArrayOfArrays_get") @set:JvmName("rectangleArrayOfArrays_set") lateinit var rectangleArrayOfArrays: Array<Array<Rectangle?>?>

    @JvmField val linkedGDGameLayerList: BasicArrayList = BasicArrayListD()

    @JvmField var tileSurfaces: IntArray = GDGameLayer.NO_TILE_SURFACES

    private var spriteMask: GDGameLayer? = this

    private var maskSource: Boolean = false

    private var assignment: Int = 0

    private var maskAssignment: Int = 0

    open fun clipToSprite(source: GDGameLayer?, anchorX: Double, anchorY: Double) {
        if (source === this) {
            return
        }
        this.spriteMask = source
        this.maskAssignment = source!!.assignment
        source!!.maskSource = true
        source!!.gdObject.maskAnchorX = anchorX
        source!!.gdObject.maskAnchorY = anchorY
    }

    @JvmField var bitmapText: GDBitmapText = GDBitmapText.EMPTY

    @JvmField var rectanglePath: GDRectanglePath = GDRectanglePath.EMPTY

    @JvmField var strokeSurface: GDStrokeSurface = GDStrokeSurface.EMPTY

    open fun initPathDrawing(absolute: Boolean, fill: Int, outline: Int, thickness: Int) {
        this.initPathDrawing(absolute, fill, outline, thickness, true)
    }

    open fun initPathDrawing(absolute: Boolean, fill: Int, outline: Int, thickness: Int, clearBetweenFrames: Boolean) {
        val drawing: GDPrimitiveDrawing = GDPrimitiveDrawing()
        drawing.clearBetweenFrames = clearBetweenFrames
        drawing.absolute = absolute
        drawing.color(true, fill)
        drawing.color(false, outline)
        drawing.outlineSize = thickness
        this.primitiveDrawing = drawing
    }

    open fun initRectanglePath(width: Double, height: Double, horizontal: Double, vertical: Double, clockwise: Boolean, corner: String, easing: String) {
        this.rectanglePath = GDRectanglePath(this, width, height, horizontal, vertical, clockwise, corner, easing)
    }

    @JvmField var abilities: GDAbilityBar = GDAbilityBar.EMPTY

    open fun initAbilityBar(atlas: String, names: String, width: Int, height: Int, x: Int, y: Int, size: Int, spacing: Int, vertical: Boolean, keys: Boolean) {
        this.abilities = GDAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys)
        this.gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
    }

    private var score: Double = 0.0

    @JvmField var viewControl: GDViewControl = GDViewControl.EMPTY

    open fun control(): GDViewControl {
        if (this.viewControl === GDViewControl.EMPTY) {
            this.viewControl = GDViewControl()
        }
        return this.viewControl
    }

    @JvmField var field: GDMarchingField = GDMarchingField.EMPTY

    @JvmField var fieldMask: GDMarchingField = GDMarchingField.EMPTY

    open fun initField(width: Int, height: Int, cellWidth: Int, cellHeight: Int) {
        this.field = GDMarchingField(width, height, cellWidth, cellHeight)
    }

    private var barMaximum: Int = 0

    private var barValue: Double = 0.0

    open fun initResourceBar(maximum: Int, value: Double) {
        this.barMaximum = maximum
        this.setBarValue(value)
    }

    open fun barValue(): Double {
        return this.barValue
    }

    open fun setBarValue(value: Double) {
        this.barValue = Math.max(0.0, Math.min(value, this.barMaximum.toDouble()))
        val frame: Int = Math.round(this.barValue).toInt()
        if (this.gdObject.setAnimationByIndex(frame)) {
            this.resetAnimation()
        }
    }

    open fun score(): Double {
        return this.score
    }

    open fun setScore(value: Double) {
        this.score = value
        this.bitmapText.setText("@" + (if (value == value.toLong().toDouble()) java.lang.Long.toString(value.toLong()) else java.lang.Double.toString(value)))
    }

    open fun initScore(asset: String, metrics: String, width: Int, height: Int, rgb: Int, value: Double) {
        this.initBitmapText(asset, metrics, 1.0, 0, 16777215, "")
        this.bitmapText.colorGlyphs("0123456789-.", rgb)
        this.gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
        this.setScore(value)
    }

    @JvmField var scrollView: GDScrollView = GDScrollView.EMPTY

    @JvmField var buttonEffect: GDButtonEffect = GDButtonEffect.EMPTY

    open fun initScrollView(asset: String, width: Int, height: Int, track: Int, thumb: Int) {
        this.scrollView = GDScrollView(asset, width, height, track, thumb)
        this.gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
    }

    private var styledText: GDRichText? = GDRichText.NONE

    open fun textStyle(): GDRichText {
        if (this.styledText === GDRichText.NONE) {
            this.styledText = GDRichText()
        }
        return this.styledText!!
    }

    open fun setTextGeometry(width: Int, height: Int) {
        this.gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
    }

    open fun initBitmapText(image: String, metrics: String, scale: Double, wrap: Int, tint: Int, initial: String) {
        if (this.bitmapText === GDBitmapText.EMPTY) {
            this.bitmapText = GDBitmapText(image, metrics, scale, wrap, tint, initial)
        }
    }

    @JvmField var pathOverlay: GDPathMotion = GDPathMotion.EMPTY

    @JvmField var emitters: Array<GDParticleEmitter?> = GDGameLayer.NO_EMITTERS

    @JvmField var tiledImage: Boolean = false

    private var mirrored: Boolean = false

    open fun reflect(source: GDGameLayer?, x: Int, y: Int, opacity: Int) {
        this.mirrored = true
        val original: GDObject = source!!.gdObject
        this.gdObject.zOrder = original.zOrder - 1
        this.setPosition(x, y, this.gdObject.zOrder)
        this.gdObject.opacity = Math.max(0, Math.min(255, opacity)).toFloat()
        this.gdObject.scaleX = original.scaleX
        if (original.animation < this.initIndexedAnimationInterfaceArrayP.size) {
            this.gdObject.animation = original.animation
            this.initIndexedAnimationInterfaceArrayP[original.animation]!!.setFrame(source!!.initIndexedAnimationInterfaceArrayP[original.animation]!!.getFrame())
        }
        this.gdObject.setAngle((-original.Angle().toInt()).toShort(), this)
        this.updateGDObject(0L)
    }

    private var unitWidth: Int = 0

    private var fullWidth: Int = 0

    open fun configureUnits(unitWidth: Int, width: Int, height: Int) {
        if (this.unitWidth == 0) {
            this.unitWidth = unitWidth
            this.fullWidth = width
            this.gdObject.updateSize(width, height)
        }
    }

    open fun setUnits(value: Double) {
        if (this.unitWidth > 0) {
            this.gdObject.updateSize(Math.max(0.0, Math.min(this.fullWidth.toDouble(), value * this.unitWidth.toDouble())).toInt(), this.gdObject.height)
        }
    }

    private var panelMargins: IntArray? = IntArray(0)

    private var panelTiled: Boolean = false

    open fun configurePanel(left: Int, top: Int, right: Int, bottom: Int, tiled: Boolean) {
        if (this.panelMargins!!.size == 0) {
            this.panelMargins = intArrayOf(left, top, right, bottom)
            this.panelTiled = tiled
        }
    }

    @JvmField var textureOffsetX: Double = 0.0

    @JvmField var textureOffsetY: Double = 0.0

    @JvmField var worldImage: Array<GDWorldImage?>? = GDGameLayer.NO_WORLD_IMAGE

    @JvmField var recolorizer: GDRecolorizer = GDRecolorizer.EMPTY

    @JvmField var skeleton: GDSkeletalSprite = GDSkeletalSprite.EMPTY

    @JvmField var tiledScene: GDTiledScene = GDTiledScene.EMPTY

    @JvmField var grid: GDMutableGrid = GDMutableGrid.EMPTY

    open fun initGrid(image: String, atlas: String, columns: Int, rows: Int, size: Int, cells: String, solid: String) {
        this.worldImage = arrayOf<GDWorldImage?>(GDWorldImage(image))
        this.grid = GDMutableGrid(this, atlas, columns, rows, size, cells, solid)
    }

    open fun initTiledScene(image: String, map: String, mode: String, index: Int, fps: Double, speed: Double) {
        this.worldImage = arrayOf<GDWorldImage?>(GDWorldImage(image))
        this.tiledScene = GDTiledScene(map, mode, index, fps, speed)
    }

    private var pathFrame: Boolean = false

    private var pathOriginX: Double = 0.0

    private var pathOriginY: Double = 0.0

    private var hasPathBox: Boolean = false

    private var pathLeft: Double = 0.0

    private var pathTop: Double = 0.0

    private var pathRight: Double = 0.0

    private var pathBottom: Double = 0.0

    open fun pathBox(x1: Int, y1: Int, x2: Int, y2: Int) {
        val sx: Double = Math.abs(this.gdObject.scaleX).toDouble()
        val sy: Double = Math.abs(this.gdObject.scaleY).toDouble()
        this.pathLeft = (Math.min(x1, x2).toDouble() - this.pathOriginX) * sx
        this.pathTop = (Math.min(y1, y2).toDouble() - this.pathOriginY) * sy
        this.pathRight = (Math.max(x1, x2).toDouble() - this.pathOriginX) * sx
        this.pathBottom = (Math.max(y1, y2).toDouble() - this.pathOriginY) * sy
        this.hasPathBox = true
    }

    open fun hasPathBox(): Boolean {
        return this.hasPathBox && this.gdObject.Angle().toInt() == 0
    }

    open fun pathContact(other: GDGameLayer?): Boolean {
        return this.getXP().toDouble() + this.pathRight >= other!!.getXP().toDouble() + other!!.pathLeft && other!!.getXP().toDouble() + other!!.pathRight >= this.getXP().toDouble() + this.pathLeft && this.getYP().toDouble() + this.pathBottom >= other!!.getYP().toDouble() + other!!.pathTop && other!!.getYP().toDouble() + other!!.pathBottom >= this.getYP().toDouble() + this.pathTop
    }

    open fun hasPathOrigin(): Boolean {
        return this.pathFrame && (this.pathOriginX != 0.0 || this.pathOriginY != 0.0)
    }

    open fun spriteOriginX(): Int {
        return Math.round(this.pathOriginX * Math.abs(this.gdObject.scaleX).toDouble()).toInt()
    }

    open fun spriteOriginY(): Int {
        return Math.round(this.pathOriginY * Math.abs(this.gdObject.scaleY).toDouble()).toInt()
    }

    open fun pathContains(x: Int, y: Int): Boolean {
        val sx: Double = Math.abs(this.gdObject.scaleX).toDouble()
        val sy: Double = Math.abs(this.gdObject.scaleY).toDouble()
        val dx: Double = (x - this.getXP()).toDouble() + this.pathOriginX * sx
        val dy: Double = (y - this.getYP()).toDouble() + this.pathOriginY * sy
        return dx >= 0.0 && dx < this.gdObject.width.toDouble() * sx && dy >= 0.0 && dy < this.gdObject.height.toDouble() * sy
    }

    open fun pathFrame(frame: Array<GDWorldImage?>, originX: Double, originY: Double) {
        this.hasPathBox = false
        this.worldImage = frame
        this.pathFrame = true
        this.pathOriginX = originX
        this.pathOriginY = originY
    }

    private var sliderAngle: Int = 0

    open fun setSliderAngle(angle: Int) {
        this.sliderAngle = if (GDCameraProjection.getInstance()!!.supportsSliderRotation()) angle else 0
    }

    open fun sliderCoordinate(x: Int, y: Int, horizontal: Boolean): Int {
        if (this.sliderAngle == 0) {
            return if (horizontal) x else y
        }
        val centerX: Double = (this.getXP() + this.getX2()).toDouble() * 0.5
        val centerY: Double = (this.getYP() + this.getY2()).toDouble() * 0.5
        val angle: Double = Math.toRadians(this.sliderAngle.toDouble())
        val dx: Double = x.toDouble() - centerX
        val dy: Double = y.toDouble() - centerY
        return Math.round(if (horizontal) centerX + dx * Math.cos(angle) + dy * Math.sin(angle) else centerY - dx * Math.sin(angle) + dy * Math.cos(angle)).toInt()
    }

    @JvmField var viewOriginX: Int = 0

    @JvmField var renderView: GDRenderView = GDRenderView.EMPTY

    @JvmField var lightMap: GDLightMap = GDLightMap.NONE

    @JvmField var selector: GDLevelSelector = GDLevelSelector.NONE

    open fun initSelector(resource: String, total: Int, unlocked: Int, showStars: Boolean, positions: IntArray) {
        if (this.selector === GDLevelSelector.NONE) {
            this.selector = GDLevelSelector(resource, total, unlocked, showStars, positions)
        }
    }

    @JvmField var minimap: GDMinimap = GDMinimap.NONE

    @JvmField var chatBubble: GDChatBubble = GDChatBubble.NONE

    open fun beginMap(follow: Boolean, round: Boolean, rotate: Boolean, padding: Double, range: Double, speed: Double, left: Double, top: Double, areaWidth: Double, areaHeight: Double, shiftX: Int, shiftY: Int, elapsed: Long) {
        if (this.minimap === GDMinimap.NONE) {
            this.minimap = GDMinimap()
        }
        this.minimap.begin(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
    }

    @JvmField var viewOriginY: Int = 0

    @JvmField var viewZoom: Double = 1.0

    private var spriteRasterWidth: Int = 0

    private var spriteRasterHeight: Int = 0

    private var projectWidth: Boolean = false

    @JvmField var titleMenu: GDTitleMenu = GDTitleMenu.EMPTY

    @JvmField var upgradePicker: GDUpgradePicker = GDUpgradePicker.EMPTY

    @JvmField var gamepadTester: Array<GDGamepadTester?> = GDGamepadTester.NONE

    @JvmField var weaponHud: GDWeaponHud = GDWeaponHud.EMPTY

    @JvmField var characterSelector: GDCharacterSelector = GDCharacterSelector.EMPTY

    @JvmField var questPanel: GDQuestUI.Panel = GDQuestUI.Panel.EMPTY

    open fun configureCharacterSelector(labels: Array<String?>, bounds: IntArray, animations: Array<Array<String?>?>) {
        this.gdObject.updateSize(bounds[0], bounds[1])
        this.updateSize()
        this.characterSelector = GDCharacterSelector(labels, bounds, animations)
    }

    open fun configureWeaponHud(width: Int, height: Int, hotkeys: Boolean) {
        this.gdObject.width = width
        this.gdObject.height = height
        this.weaponHud = GDWeaponHud(width, height, hotkeys)
    }

    @JvmField var gameOverDialog: GDGameOverDialog = GDGameOverDialog.EMPTY

    @JvmField var dialogueBox: GDDialogueBox = GDDialogueBox.EMPTY

    @JvmField var transition: Array<GDFlashTransition?> = GDFlashTransition.NONE

    open fun configureUpgradePicker(title: String, subtitle: String, rerollText: String, rerolls: Int, spacing: Int, pause: Boolean, darken: Boolean, escape: Boolean) {
        this.upgradePicker = GDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
    }

    @JvmField var dialog: GDSettingsDialog = GDSettingsDialog.EMPTY

    @JvmField var shop: GDShopDialog = GDShopDialog.EMPTY

    @JvmField var floatingLabel: String? = ""

    @JvmField var sceneLayerVisible: Boolean = true

    @get:JvmName("gdObject_get") @set:JvmName("gdObject_set") lateinit var gdObject: GDObject

    @get:JvmName("primitiveDrawing_get") @set:JvmName("primitiveDrawing_set") lateinit var primitiveDrawing: Animation

    @JvmField var scalableProcessor: ScalableBaseProcessor = ScalableBaseProcessor.getInstance()

    open inner class MoveProcessor : Processor {
        private var gameLayer: GDGameLayer? = null

        constructor(gameLayer: GDGameLayer) : super() {
            this.gameLayer = gameLayer
        }

        public override fun processt(timeDelta: Long) {
            this.gameLayer!!.move()
        }

    }

    open inner class MoveAndUpdateProcessor : Processor {
        private var gameLayer: GDGameLayer? = null

        constructor(gameLayer: GDGameLayer) : super() {
            this.gameLayer = gameLayer
        }

        public override fun processt(timeDelta: Long) {
            this.gameLayer!!.move()
            this.gameLayer!!.updateGDObject(timeDelta)
        }

    }

    @JvmField var moveProcessor: Processor = this.MoveProcessor(this)

    @JvmField var processor: Processor = this.moveProcessor

    @JvmField var velocityBehavior: VelocityBehaviorBase = DragVelocityBehavior.instance

    private var centeredTextBox: Boolean = false

    open fun configureCenteredText(width: Int, height: Int) {
        this.centeredTextBox = true
        this.gdObject.width = width
        this.gdObject.height = height
        this.updateSize()
    }

    open fun hitTop(): Int {
        return this.getYP() - (if (this.centeredTextBox) this.gdObject.height / 2 else 0)
    }

    open fun hitBottom(): Int {
        return this.getY2() - (if (this.centeredTextBox) this.gdObject.height / 2 else 0)
    }

    open fun configureTextBackdrop(resource: String) {
        GDCameraProjection.getInstance()!!.textBackdrop(this, resource)
    }

    open inner class GDTextChangeListener : TextChangeListener {
        private var gameLayer: GDGameLayer? = null

        constructor(gameLayer: GDGameLayer) : super() {
            this.gameLayer = gameLayer
        }

        public override fun onMeasure() {
            if (!this.gameLayer!!.centeredTextBox) {
                this.gameLayer!!.onMeasure()
            }
        }

    }

    private var textChangeListener: TextChangeListener? = this.GDTextChangeListener(this)

    constructor(primitiveDrawing: Animation, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, behaviorList: BasicArrayList, velocityInterface: VelocityProperties, remoteInfo: RemoteInfo, groupInterface: Array<Group?>, gdName: String, animationInterfaceFactoryInterfaceArray: Array<AnimationInterfaceFactoryInterface?>, proceduralAnimationInterfaceFactoryInterfaceArray: Array<BasicAnimationInterfaceFactoryInterface?>, layerInfo: Rectangle, rectangleArrayOfArrays: Array<Array<Rectangle?>?>, viewPosition: ViewPosition, gdObject: GDObject, animationBehavior: GDAnimationBehaviorBase, rotationAdjustment: Boolean) : super(remoteInfo, groupInterface, gdName, layerInfo, viewPosition) {
        this.primitiveDrawing = primitiveDrawing
        this.gameLayerList = gameLayerList
        this.gameLayerDestroyedList = gameLayerDestroyedList
        this.behaviorList = behaviorList
        this.gdObject = gdObject
        this.animationPaused = false
        this.projectWidth = false
        this.velocityInterface = velocityInterface
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        this.initPosition()
        this.worldImage = gdObject.sharedFrame
        val factories: Array<AnimationInterfaceFactoryInterface?> = if (this.worldImage!!.size == 0) animationInterfaceFactoryInterfaceArray else GDGameLayer.SHARED_FRAME_FACTORY
        val size: Int = factories.size
        val spriteProjection: GDCameraProjection? = GDCameraProjection.getInstance()
        val rasterLimit: Int = if (AndroidUtil.isAndroid()) GDGameLayer.MAX_ANDROID_SPRITE_EDGE else java.lang.Integer.MAX_VALUE
        val targetWidth: Int = this.gdObject.Width(NullGraphics.NULL_GRAPHICS)
        val targetHeight: Int = this.gdObject.Height(NullGraphics.NULL_GRAPHICS)
        val longestSide: Int = Math.max(targetWidth, targetHeight)
        if (longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0) {
            this.spriteRasterWidth = Math.max(1, (targetWidth.toLong() * rasterLimit.toLong() / longestSide.toLong()).toInt())
            this.spriteRasterHeight = Math.max(1, (targetHeight.toLong() * rasterLimit.toLong() / longestSide.toLong()).toInt())
        } else {
            this.spriteRasterWidth = 0
            this.spriteRasterHeight = 0
        }
        var index: Int = 0
        while (index < size) {
            val animationName: String = this.gdObject.getAnimationFromIndex(index)
            val scaleProperties: ScaleProperties = ScaleProperties()
            scaleProperties.scaleX = this.gdObject.initScaleX * this.gdObject.customScale
            scaleProperties.scaleY = this.gdObject.initScaleY * this.gdObject.customScale
            scaleProperties.scaleWidth = if (this.spriteRasterWidth > 0) this.spriteRasterWidth else targetWidth
            scaleProperties.scaleHeight = if (this.spriteRasterHeight > 0) this.spriteRasterHeight else targetHeight
            if (this.spriteRasterWidth == 0 && animationName !== StringUtil.getInstance().EMPTY_STRING && animationName.indexOf(GDGameLayer.HACK_ANIMATION_NAME) >= 0) {
                scaleProperties.shouldScale = true
            }
            if (!(factories[index] is CustomTextBoxIndexedAnimationFactory)) {
                factories[index]!!.setInitialScale(scaleProperties)
            }
            index++
        }
        this.initIndexedAnimationInterfaceArrayP = animationBehavior.init(this.gdObject, factories)
        for (animation in this.initIndexedAnimationInterfaceArrayP) {
            spriteProjection!!.prepareSprite(animation)
        }
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP)
        if (this.initIndexedAnimationInterfaceArrayP[0]!!.getSize() >= 90 && rotationAdjustment) {
            this.resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance()
        } else {
            this.resetAnimationBehavior = ResetAnimationBehavior.getInstance()
        }
        animationBehavior.add(this)
        var dimensionalBehavior: GDTwodBehavior? = null
        if (this.initIndexedAnimationInterfaceArrayP.size > 0 && this.initIndexedAnimationInterfaceArrayP[0]!!.isThreed()) {
            dimensionalBehavior = GDThreedBehavior(animationBehavior, this.initIndexedAnimationInterfaceArrayP as Array<RotationAnimation?>)
        } else {
            dimensionalBehavior = GDTwodBehavior(animationBehavior)
        }
        this.dimensionalBehavior = dimensionalBehavior
        this.combatBaseBehaviorP = CombatBaseBehavior(DamageableBaseBehavior.getInstance(), GDDestroyableSimpleBehavior(this))
        this.dimensionalBehavior!!.reset(this, gdObject)
        this.rectangleArrayOfArrays = rectangleArrayOfArrays
    }

    open fun hasCollisionMask(): Boolean {
        if (this.rectangleArrayOfArrays != null && this.rectangleArrayOfArrays.size > 0 && this.rectangleArrayOfArrays[0]!!.size > 0) {
            return true
        } else {
            return false
        }
        throw IllegalStateException()
    }

    open fun setGDObject(gdObject: GDObject) {
        this.assignment++
        this.gamepadTester = GDGamepadTester.NONE
        this.strokeSurface = GDStrokeSurface.EMPTY
        if (this.skeleton !== GDSkeletalSprite.EMPTY) {
            this.skeleton = GDSkeletalSprite.EMPTY
            this.worldImage = GDGameLayer.NO_WORLD_IMAGE
        }
        this.spriteMask = this
        this.maskSource = false
        val size: Int = this.initIndexedAnimationInterfaceArrayP.size
        var index: Int = 0
        while (index < size) {
            this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[index]!!)
            this.initIndexedAnimationInterfaceArrayP[index]!!.setFrame(this.frameUtil.getFrameForAngle(0.toShort(), 1))
            index++
        }
        gdObject.angleP = this.gdObject.angleP
        this.dimensionalBehavior!!.getAnimationBehavior().setAnimationArray(this.initIndexedAnimationInterfaceArrayP)
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP)
        this.dimensionalBehavior!!.reset(this, gdObject)
        this.gdObject = gdObject
        this.animationPaused = false
        this.projectWidth = false
        this.recolorizer = GDRecolorizer.EMPTY
        this.mirrored = false
        this.emitters = GDGameLayer.NO_EMITTERS
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        this.initPosition()
        this.setDestroyed(false)
    }

    public override fun set(gl: GL) {
        val size: Int = this.initIndexedAnimationInterfaceArrayP.size
        var openGLSurfaceChangedInterface: OpenGLSurfaceChangedInterface? = null
        var index: Int = 0
        while (index < size) {
            openGLSurfaceChangedInterface = this.initIndexedAnimationInterfaceArrayP[index] as OpenGLSurfaceChangedInterface?
            openGLSurfaceChangedInterface!!.set(gl)
            index++
        }
    }

    open fun getVelocityProperties(): VelocityProperties {
        return this.velocityInterface
    }

    open fun setRotation(angleAdjustment: Short) {
        this.dimensionalBehavior!!.getAnimationBehavior().setRotation(this, angleAdjustment)
    }

    open fun getInitIndexedAnimationInterfaceArray(): Array<IndexedAnimation?> {
        return this.initIndexedAnimationInterfaceArrayP
    }

    open fun setIndexedAnimationInterfaceArray(animationInterface: Array<IndexedAnimation?>) {
        this.indexedAnimationInterfaceArrayP = animationInterface
    }

    open fun getIndexedAnimationInterfaceArray(): Array<IndexedAnimation?> {
        return this.indexedAnimationInterfaceArrayP
    }

    open fun getIndexedAnimationInterface(): IndexedAnimation {
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation]!!
    }

    open fun getCombatBaseBehavior(): CombatBaseBehavior {
        return this.combatBaseBehaviorP
    }

    public override fun damage(damage: Int, damageType: Int) {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType)
    }

    public override fun getDamage(damageType: Int): Int {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType)
    }

    public override fun isDestroyed(): Boolean {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed()
    }

    open fun setDestroyed(destroyed: Boolean) {
        this.gameLayerList.remove(this)
        this.gameLayerDestroyedList.add(this)
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed)
    }

    public override fun move() {
        val velocityX: Long = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled()
        val velocityY: Long = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled()
        this.realX = this.realX + velocityX
        this.realY = this.realY + velocityY
        val scaleFactorValue: Int = this.scaleFactorFactory!!.DEFAULT_SCALE_VALUE
        val x: Int = (this.realX / scaleFactorValue.toLong()).toInt()
        val y: Int = (this.realY / scaleFactorValue.toLong()).toInt()
        super.setPosition(x, y, this.z)
    }

    open fun isMovingX(): Int {
        return this.velocityInterface.getVelocityXBasicDecimalP().getScaled() / this.SCALE_FACTOR
    }

    open fun isMovingY(): Int {
        return this.velocityInterface.getVelocityYBasicDecimalP().getScaled() / this.SCALE_FACTOR
    }

    public override fun setPosition(x: Int, y: Int, z: Int) {
        super.setPosition(x, y, z)
        val scaleFactorValue: Int = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE
        this.realX = (x * scaleFactorValue).toLong()
        this.realY = (y * scaleFactorValue).toLong()
    }

    open fun AddForceUsingPolarCoordinates(angle: Double, length: Double, clearing: Double) {
        this.AddForceUsingPolarCoordinates(angle.toFloat(), length.toFloat(), clearing.toFloat())
    }

    open fun AddForceUsingPolarCoordinates(angle: Float, length: Float, clearing: Float) {
        var adjustedAngle: Short = angle.toInt().toShort()
        while (adjustedAngle.toInt() > 359) {
            adjustedAngle = (adjustedAngle.toInt() - 360).toShort()
        }
        while (adjustedAngle.toInt() < 0) {
            adjustedAngle = (adjustedAngle.toInt() + 360).toShort()
        }
        this.gdObject.forceAngle = adjustedAngle.toInt()
        this.velocityInterface.setVelocityi(length.toLong() * this.SCALE_FACTOR2.toLong(), adjustedAngle.toInt(), 0)
        if (clearing == 1.0f) {
            if (this.processor === this.moveProcessor) {
                this.processor = this.MoveAndUpdateProcessor(this)
            }
        }
    }

    open fun linearVelocityAngle(): Int {
        val vx: Long = this.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
        val vy: Long = this.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
        return Math.round(Math.toDegrees(Math.atan2(vy.toDouble(), vx.toDouble()))).toInt()
    }

    open fun StopForce() {
        this.velocityInterface.setVelocityi(0L, 0, 0)
    }

    open fun AddForce(x: Double, y: Double) {
        this.AddForce(Math.round(x).toInt(), Math.round(y).toInt())
    }

    open fun AddForce(x: Int, y: Int) {
        this.velocityInterface.getVelocityXBasicDecimalP().setint(x * this.SCALE_FACTOR2)
        this.velocityInterface.getVelocityYBasicDecimalP().setint(y * this.SCALE_FACTOR2)
    }

    private var placementX: Int = 0

    private var placementY: Int = 0

    private var hasPlacement: Boolean = false

    open fun rememberPlacement() {
        this.placementX = this.gdObject.xP
        this.placementY = this.gdObject.yP
        this.hasPlacement = true
    }

    open fun restorePlacement() {
        if (this.titleMenu !== GDTitleMenu.EMPTY) {
            this.titleMenu.reset(this)
        }
        if (this.upgradePicker !== GDUpgradePicker.EMPTY) {
            this.upgradePicker.reset()
        }
        if (this.characterSelector !== GDCharacterSelector.EMPTY) {
            this.characterSelector.reset()
        }
        if (this.gameOverDialog !== GDGameOverDialog.EMPTY) {
            this.gameOverDialog.reset()
        }
        if (this.dialogueBox !== GDDialogueBox.EMPTY) {
            this.dialogueBox.reset()
        }
        this.transition = GDFlashTransition.NONE
        this.textEntryActive = false
        this.textEntryValue = ""
        if (this.dialog !== GDSettingsDialog.EMPTY) {
            this.dialog.reset(this)
        }
        if (this.shop !== GDShopDialog.EMPTY) {
            this.shop.reset(this)
        }
        this.floatingLabel = ""
        if (this.hasPlacement) {
            this.gdObject.setX(this.placementX)
            this.gdObject.setY(this.placementY)
            this.updatePosition()
        }
    }

    open fun updatePosition() {
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
    }

    open fun updateSize() {
        this.setWidth(this.gdObject.width)
        this.setHeight(this.gdObject.height)
    }

    open fun process(timeDelta: Long) {
        this.processor.processt(timeDelta)
    }

    open fun updateGDObject(timeDelta: Long) {
        this.gdObject.setX(this.x)
        this.gdObject.setY(this.y)
        this.updateRotation(timeDelta)
        var opacity: Int = this.gdObject.opacity.toInt()
        if (opacity < 0) {
            opacity = 0
        }
        val size: Int = this.initIndexedAnimationInterfaceArrayP.size
        var index: Int = 0
        while (index < size) {
            this.initIndexedAnimationInterfaceArrayP[index]!!.setAlpha(opacity)
            this.scalableProcessor.process(this, this.initIndexedAnimationInterfaceArrayP[index]!!)
            if (this.gdObject.basicColor !== BasicColorFactory.getInstance().NULL_COLOR) {
                this.initIndexedAnimationInterfaceArrayP[index]!!.changeBasicColor(this.gdObject.basicColor!!)
            }
            index++
        }
    }

    open fun hasAnimationEnded(): Boolean {
        val current: IndexedAnimation? = this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation]
        return GDIndividualAnimationBehavior.hasAnimationEnded(current!!)
    }

    private fun resetFrameTime(animation: IndexedAnimation) {
        if (animation.getAnimationBehavior() is IndexedAnimationBehavior) {
            val behavior: IndexedAnimationBehavior = animation.getAnimationBehavior() as IndexedAnimationBehavior
            behavior.elapsedTime = 0L
        }
    }

    private var timedAnimation: Int = -1

    @JvmField var animationPaused: Boolean = false

    private var pausedFrame: Int = 0

    open fun pauseAnimation() {
        this.pausedFrame = this.getIndexedAnimationInterface().getFrame()
        this.animationPaused = true
    }

    open fun changeFrame(frame: Int) {
        this.getIndexedAnimationInterface().setFrame(frame)
        this.pausedFrame = frame
    }

    private var singleFrameElapsed: Long = 0L

    private var singleFrameDuration: Int = 0

    open fun advanceSingleFrame(delta: Long, duration: Int) {
        if (this.timedAnimation != this.gdObject.animation) {
            this.timedAnimation = this.gdObject.animation
            this.singleFrameElapsed = 0L
        }
        this.singleFrameDuration = duration
        if (!this.animationPaused && duration >= 0 && this.singleFrameElapsed < duration.toLong()) {
            this.singleFrameElapsed += Math.round(delta.toDouble() * Math.abs(this.gdObject.timeScale.toDouble()))
        }
    }

    open fun singleFrameEnded(): Boolean {
        if (this.timedAnimation != this.gdObject.animation) {
            return false
        }
        return this.singleFrameDuration >= 0 && this.singleFrameElapsed >= this.singleFrameDuration.toLong()
    }

    open fun resetAnimation() {
        this.pausedFrame = 0
        this.timedAnimation = -1
        this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation]!!)
        this.resetAnimationBehavior!!.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation)
    }

    open fun animate(timeDelta: Long) {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100)
        if (this.gdObject.video !== GDVideoTimeline.EMPTY) {
            val clip: GDVideoTimeline = this.gdObject.video
            clip.advance(timeDelta)
            this.gdObject.animation = clip.strip()
            this.changeFrame(clip.offset())
        } else if (this.animationPaused) {
            val current: IndexedAnimation = this.getIndexedAnimationInterface()
            if (current.getFrame() != this.pausedFrame && this.pausedFrame >= 0 && this.pausedFrame < current.getSize()) {
                current.setFrame(this.pausedFrame)
            }
        } else {
            this.dimensionalBehavior!!.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta)
        }
        this.primitiveDrawing.nextFrame()
    }

    open fun updateRotation(timeDelta: Long) {
        this.dimensionalBehavior!!.updateRotation(this, timeDelta)
    }

    open fun setScaleWidth(value: Float) {
        this.gdObject.scaleX = value
        this.projectWidth = GDCameraProjection.getInstance()!!.supportsWidthScale() && this.scalableProcessor === ScalableBaseProcessor.getInstance()
        if (!this.projectWidth) {
            this.setScalable()
            this.updateGDObject(0L)
        }
        this.updateSize()
    }

    open fun setScalable() {
        this.projectWidth = false
        if (this.scalableProcessor === ScalableBaseProcessor.getInstance()) {
            val size: Int = this.initIndexedAnimationInterfaceArrayP.size
            var index: Int = 0
            while (index < size) {
                this.initIndexedAnimationInterfaceArrayP[index]!!.setMaxScale(5.0f, 5.0f)
                index++
            }
        }
        this.scalableProcessor = ScalableProcessor.getInstance()
    }

    open fun isDestination(gdGameLayer: GDGameLayer): Boolean {
        throw RuntimeException()
    }

    open fun AnimationFrameCount(): Int {
        return this.getIndexedAnimationInterface().getSize()
    }

    public override fun paint(graphics: Graphics) {
        this.paintView(graphics, this.viewOriginX, this.viewOriginY, false)
    }

    open fun paintView(graphics: Graphics, originX: Int, originY: Int, captured: Boolean) {
        if (this.maskSource) {
            return
        }
        val source: GDGameLayer? = this.spriteMask
        if (source === this || !source!!.maskSource || source!!.assignment != this.maskAssignment) {
            this.paintContents(graphics, originX, originY, captured)
            return
        }
        val mask: GDObject = source!!.gdObject
        val width: Int = Math.round(mask.width.toFloat() * Math.abs(mask.scaleX))
        val height: Int = Math.round(mask.height.toFloat() * Math.abs(mask.scaleY))
        if (width <= 0 || height <= 0) {
            return
        }
        val x: Int = source!!.getXP() - (if (captured) originX else source!!.viewOriginX) - Math.round(width.toDouble() * mask.maskAnchorX).toInt()
        val y: Int = source!!.getYP() - (if (captured) originY else source!!.viewOriginY) - Math.round(height.toDouble() * mask.maskAnchorY).toInt()
        val clipX: Int = graphics.getClipX()
        val clipY: Int = graphics.getClipY()
        val clipWidth: Int = graphics.getClipWidth()
        val clipHeight: Int = graphics.getClipHeight()
        val projection: GDCameraProjection? = GDCameraProjection.getInstance()
        val saved: Int = projection!!.clipViewport(graphics, x, y, width, height)
        try {
            this.paintContents(graphics, originX, originY, captured)
        } finally {
            projection!!.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight)
        }
    }

    private fun paintContents(graphics: Graphics, originX: Int, originY: Int, captured: Boolean) {
        if (!this.sceneLayerVisible) {
            return
        }
        if (this.transition.size != 0) {
            this.transition[0]!!.paint(graphics)
            return
        }
        if (this.lightMap !== GDLightMap.NONE) {
            this.lightMap.paint(graphics)
            return
        }
        if (this.chatBubble !== GDChatBubble.NONE) {
            this.chatBubble.paint(graphics, this)
            return
        }
        try {
            super.paintFirst(graphics)
            val viewPosition: ViewPositionBase = this.getViewPosition()
            val x: Int = viewPosition.getX() - originX
            val y: Int = viewPosition.getY() - originY
            if (this.strokeSurface !== GDStrokeSurface.EMPTY) {
                this.strokeSurface.paint(graphics, x, y)
                return
            }
            if (!captured && this.renderView !== GDRenderView.EMPTY && this.renderView.paint(graphics, x, y, this.gdObject.width, this.gdObject.height)) {
                return
            }
            val zoom: Double = if (captured) 1.0 else this.viewZoom
            val projection: GDCameraProjection? = GDCameraProjection.getInstance()
            val widthScale: Float = if (this.projectWidth) Math.abs(this.gdObject.scaleX) else 1.0f
            if (widthScale == 0.0f) {
                return
            }
            val spriteGraphics: Graphics? = if (widthScale == 1.0f) graphics else projection!!.scaleWidth(graphics, widthScale, x)
            if (this.mirrored) {
                projection!!.reflect(graphics, zoom, y, this.gdObject.height)
            } else if (zoom != 1.0) {
                projection!!.transform(graphics, zoom)
            }
            if (this.sliderAngle != 0) {
                projection!!.rotateSlider(graphics, zoom, this.sliderAngle, x + (this.getX2() - this.getXP()) / 2, y + (this.getY2() - this.getYP()) / 2)
            }
            val palette: GDRecolorizer = this.recolorizer
            val fade: Boolean = this.gdObject.opacity < 255.0f && (if (palette === GDRecolorizer.EMPTY) this.worldImage!!.size == 0 else this.tiledImage || this.panelMargins!!.size > 0)
            val previousAlpha: Float = if (fade) projection!!.beginOpacity(graphics, Math.max(0.0f, this.gdObject.opacity / 255.0f)) else 1.0f
            try {
                if (this.field !== GDMarchingField.EMPTY) {
                    this.field.paintFill(graphics)
                }
                if (this.fieldMask !== GDMarchingField.EMPTY && this.worldImage!!.size > 0) {
                    this.fieldMask.paint(spriteGraphics, this.worldImage!![0], x, y)
                    return
                }
                if (this.emitters.size != 0) {
                    this.emitters[0]!!.paint(graphics, x, y)
                    return
                }
                if (this.pathOverlay !== GDPathMotion.EMPTY) {
                    this.pathOverlay.paint(this, graphics, x, y)
                }
                if (this.viewControl !== GDViewControl.EMPTY) {
                    this.viewControl.paint(graphics, x, y)
                    return
                }
                if (this.dialogueBox !== GDDialogueBox.EMPTY) {
                    this.dialogueBox.paint(graphics, x, y, this.gdObject.width, this.gdObject.height)
                    return
                }
                if (this.gameOverDialog !== GDGameOverDialog.EMPTY) {
                    this.gameOverDialog.paint(graphics, x, y, this.gdObject.width, this.gdObject.height)
                    return
                }
                if (this.questPanel !== GDQuestUI.Panel.EMPTY) {
                    this.questPanel.paint(graphics, x, y)
                    return
                }
                if (this.characterSelector !== GDCharacterSelector.EMPTY) {
                    this.characterSelector.paint(graphics, x, y)
                    return
                }
                if (this.weaponHud !== GDWeaponHud.EMPTY) {
                    this.weaponHud.paint(graphics, x, y, System.currentTimeMillis())
                    return
                }
                if (this.gamepadTester.size > 0) {
                    this.gamepadTester[0]!!.paint(graphics, this, x, y)
                    return
                }
                if (this.upgradePicker !== GDUpgradePicker.EMPTY) {
                    this.upgradePicker.paint(graphics, x, y, this.gdObject.width, this.gdObject.height)
                    return
                }
                if (this.abilities !== GDAbilityBar.EMPTY) {
                    this.abilities.paint(graphics, x, y)
                    return
                }
                if (this.buttonEffect !== GDButtonEffect.EMPTY && this.buttonEffect.paint(graphics, x, y)) {
                    return
                }
                if (this.scrollView !== GDScrollView.EMPTY) {
                    this.scrollView.paint(graphics, x, y)
                    return
                }
                if (this.styledText !== GDRichText.NONE && this.styledText!!.paint(graphics, this, x, y)) {
                    this.primitiveDrawing.paintXY(graphics, x, y)
                } else if (this.worldImage!!.size > 0 || palette !== GDRecolorizer.EMPTY) {
                    val image: GDWorldImage? = if (palette === GDRecolorizer.EMPTY) this.worldImage!![0] else palette.frame(this.gdObject.animation, this.getIndexedAnimationInterface().getFrame())
                    if (this.pathFrame) {
                        val sx: Float = Math.abs(this.gdObject.scaleX)
                        val sy: Float = Math.abs(this.gdObject.scaleY)
                        image!!.draw(graphics, x - Math.round(this.pathOriginX * sx.toDouble()).toInt(), y - Math.round(this.pathOriginY * sy.toDouble()).toInt(), this.gdObject.Angle().toInt(), Math.round(this.gdObject.width.toFloat() * sx), Math.round(this.gdObject.height.toFloat() * sy))
                    } else if (this.panelMargins!!.size > 0) {
                        image!!.panel(graphics, x, y, this.gdObject.width, this.gdObject.height, this.panelMargins, this.panelTiled)
                    } else if (this.tiledImage) {
                        image!!.tile(graphics, x, y, this.gdObject.width, this.gdObject.height, Math.floor(this.textureOffsetX).toInt(), Math.floor(this.textureOffsetY).toInt(), this.gdObject.opacity.toInt())
                    } else {
                        val rgb: Int = if (this.gdObject.basicColor === BasicColorFactory.getInstance().NULL_COLOR) 16777215 else this.gdObject.basicColor!!.intValue() and 16777215
                        val opacity: Int = Math.max(0, Math.min(255, this.gdObject.opacity.toInt()))
                        if (this.worldImage === this.gdObject.sharedFrame && this.worldImage!!.size > 0 && palette === GDRecolorizer.EMPTY && rgb == 16777215 && opacity == 255 && this.gdObject.Angle().toInt() == 0 && this.gdObject.width == image!!.getSource()!!.getWidth() && this.gdObject.height == image!!.getSource()!!.getHeight()) {
                            graphics.drawImage(image!!.getSource()!!, x, y, Graphics.LEFT or Graphics.TOP)
                        } else {
                            image!!.draw(graphics, x - this.skeleton.offsetX(this.gdObject.width), y - this.skeleton.offsetY(this.gdObject.height), this.gdObject.Angle().toInt(), this.gdObject.width, this.gdObject.height, (opacity shl 24) or rgb)
                        }
                    }
                } else if (this.bitmapText === GDBitmapText.EMPTY) {
                    if (this.centeredTextBox) {
                        val text: TextInterface? = this.initIndexedAnimationInterfaceArrayP[0] as TextInterface?
                        val textX: Int = x + (this.gdObject.width - text!!.getWidth()) / 2
                        val textY: Int = y - text!!.getFontHeight() / 2
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation]!!.paintXY(spriteGraphics!!, textX, textY)
                    } else if (this.spriteRasterWidth > 0) {
                        val width: Int = this.gdObject.width
                        val height: Int = this.gdObject.height
                        val left: Int = spriteGraphics!!.getClipX()
                        val top: Int = spriteGraphics!!.getClipY()
                        val clipWidth: Int = spriteGraphics!!.getClipWidth()
                        val clipHeight: Int = spriteGraphics!!.getClipHeight()
                        val saved: Int = projection!!.clipViewport(spriteGraphics, x, y, width, height)
                        try {
                            val transformed: Boolean = projection!!.viewport(spriteGraphics, x, y, width.toFloat() / this.spriteRasterWidth.toFloat(), height.toFloat() / this.spriteRasterHeight.toFloat())
                            this.indexedAnimationInterfaceArrayP[this.gdObject.animation]!!.paintXY(spriteGraphics!!, if (transformed) 0 else x, if (transformed) 0 else y)
                        } finally {
                            projection!!.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight)
                        }
                    } else {
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation]!!.paintXY(spriteGraphics!!, x, y)
                    }
                    this.primitiveDrawing.paintXY(graphics, x, y)
                } else if (this.gdObject.opacity > 0.0f) {
                    this.bitmapText.paint(graphics, x, y)
                }
            } finally {
                if (fade) {
                    projection!!.endOpacity(graphics, previousAlpha)
                }
                if (this.sliderAngle != 0 || this.mirrored || zoom != 1.0) {
                    projection!!.transform(graphics, 1.0)
                }
            }
            if (this.titleMenu !== GDTitleMenu.EMPTY) {
                this.titleMenu.paint(graphics, x, y)
            }
            if (this.dialog !== GDSettingsDialog.EMPTY) {
                this.dialog.paint(graphics, x, y)
            }
            if (this.shop !== GDShopDialog.EMPTY) {
                this.shop.paint(graphics, x, y)
            }
            if (!this.floatingLabel!!.isEmpty()) {
                GDShopDialog.paintNotice(graphics, x, y, this.floatingLabel)
            }
            if (this.selector !== GDLevelSelector.NONE) {
                this.selector.paint(graphics, x, y)
            }
            if (this.minimap !== GDMinimap.NONE) {
                this.minimap.paint(graphics, x, y)
            }
            if (!captured && !AndroidUtil.isAndroid() && this.bitmapText === GDBitmapText.EMPTY && this.worldImage!!.size == 0) {
                this.paintDebug(graphics)
            }
        } catch (e: Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e)
        }
    }

    public override fun paintThreed(graphics: Graphics) {
        if (!this.sceneLayerVisible) {
            return
        }
        try {
            val viewPosition: ViewPositionBase = this.getViewPosition()
            val x: Int = viewPosition.getX() - this.viewOriginX
            val y: Int = viewPosition.getY() - this.viewOriginY
            val z: Int = viewPosition.getZ()
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation]!!.paintThreedXYZ(graphics, x, y, z)
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z)
        } catch (e: Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e)
        }
    }

    open fun paintPoints(graphics: Graphics) {
    }

    open fun paintAngle(angle: Short, graphics: Graphics) {
        val adjustedAngle: Int = angle.toInt()
    }

    public override fun paintDebug(graphics: Graphics) {
        if (!this.sceneLayerVisible) {
            return
        }
        super.paintDebug(graphics)
        this.getCollidableInferface().paint(this, graphics)
    }

    open fun setBasicColor(basicColor: BasicColor?) {
        this.initIndexedAnimationInterfaceArrayP[0]!!.setBasicColorP(basicColor!!)
    }

    open fun setBackgroundBasicColor(basicColor: BasicColor) {
        this.initIndexedAnimationInterfaceArrayP[0]!!.setBackgroundBasicColorP(basicColor)
    }

    open fun setText(value: Int) {
        this.setText(java.lang.Integer.toString(value))
    }

    open fun setText(text: String?) {
        val textInterface: TextInterface? = this.initIndexedAnimationInterfaceArrayP[0] as TextInterface?
        if (text == null) {
            textInterface!!.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener!!)
        } else {
            textInterface!!.setTextWithOnMeasure(text!!, this.textChangeListener!!)
        }
    }

    open fun onMeasure() {
        throw RuntimeException()
    }

    @JvmField var textEntryActive: Boolean = false

    @JvmField var textEntryValue: String = ""

    open fun Text(): String {
        if (this.textEntryActive) {
            return this.textEntryValue
        }
        val textInterface: TextInterface? = this.initIndexedAnimationInterfaceArrayP[0] as TextInterface?
        return textInterface!!.getText()
    }

    open fun getDimensionalBehavior(): GDTwodBehavior {
        return this.dimensionalBehavior!!
    }

    open fun setValue(value: Int) {
        throw RuntimeException()
    }

    open fun Value(): Int {
        throw RuntimeException()
    }

    public override fun toStringAppend(stringBuffer: StringMaker) {
        super.toStringAppend(stringBuffer)
        if (this.dimensionalBehavior != null) {
            this.dimensionalBehavior!!.getAnimationBehavior().toString(this.gdObject, stringBuffer)
        }
        stringBuffer.append(this.gdObject.toString())
    }

    public override fun toString(): String {
        val stringBuffer: StringMaker = StringMaker()
        this.toStringAppend(stringBuffer)
        return stringBuffer.toString()
    }

}


