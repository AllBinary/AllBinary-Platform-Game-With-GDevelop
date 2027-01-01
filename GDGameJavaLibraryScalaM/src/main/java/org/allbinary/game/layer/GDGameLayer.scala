/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary * * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. * * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. * * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.javax.microedition.khronos.opengles.GL
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.AndroidUtil
import _root_.org.allbinary.game.canvas.GDPathMotion
import _root_.org.allbinary.game.canvas.GDTitleMenu
import _root_.org.allbinary.game.canvas.GDUpgradePicker
import _root_.org.allbinary.game.canvas.GDGamepadTester
import _root_.org.allbinary.game.canvas.GDWeaponHud
import _root_.org.allbinary.game.canvas.GDCharacterSelector
import _root_.org.allbinary.game.canvas.GDQuestUI
import _root_.org.allbinary.game.canvas.GDGameOverDialog
import _root_.org.allbinary.game.canvas.GDDialogueBox
import _root_.org.allbinary.game.canvas.GDFlashTransition
import _root_.org.allbinary.game.canvas.GDRecolorizer
import _root_.org.allbinary.game.canvas.GDSettingsDialog
import _root_.org.allbinary.game.canvas.GDShopDialog
import _root_.javax.microedition.lcdui.NullGraphics
import _root_.org.allbinary.animation.Animation
import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.animation.IndexedAnimationBehavior
import _root_.org.allbinary.animation.NullIndexedAnimationFactory
import _root_.org.allbinary.animation.NullRotationAnimationFactory
import _root_.org.allbinary.animation.RotationAnimation
import _root_.org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
import _root_.org.allbinary.animation.text.TextChangeListener
import _root_.org.allbinary.canvas.Processor
import _root_.org.allbinary.game.combat.CombatBaseBehavior
import _root_.org.allbinary.game.combat.damage.DamageableBaseBehavior
import _root_.org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.game.layout.GDVideoTimeline
import _root_.org.allbinary.game.identification.Group
import _root_.org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
import _root_.org.allbinary.game.multiplayer.layer.RemoteInfo
import _root_.org.allbinary.game.physics.velocity.VelocityProperties
import _root_.org.allbinary.game.physics.velocity.DragVelocityBehavior
import _root_.org.allbinary.game.physics.velocity.VelocityBehaviorBase
import _root_.org.allbinary.graphics.Rectangle
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.math.ScaleFactorFactory
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.math.FrameUtil
import _root_.org.allbinary.media.ScaleProperties
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.allbinary.view.ViewPosition
import _root_.org.allbinary.view.ViewPositionBase
import _root_.org.allbinary.animation.text.TextInterface
import _root_.org.allbinary.graphics.color.BasicColorFactory

/**  *  * @author User  */
class GDGameLayer(param_primitiveDrawing : Animation, param_gameLayerList : BasicArrayList, param_gameLayerDestroyedList : BasicArrayList, param_behaviorList : BasicArrayList, param_velocityInterface : VelocityProperties, param_remoteInfo : RemoteInfo, param_groupInterface : Array[Group], param_gdName : String, param_animationInterfaceFactoryInterfaceArray : Array[AnimationInterfaceFactoryInterface], param_proceduralAnimationInterfaceFactoryInterfaceArray : Array[BasicAnimationInterfaceFactoryInterface], param_layerInfo : Rectangle, param_rectangleArrayOfArrays : Array[Array[Rectangle]], param_viewPosition : ViewPosition, param_gdObject : GDObject, param_animationBehavior : GDAnimationBehaviorBase, param_rotationAdjustment : Boolean) extends MultiPlayerGameLayer(param_remoteInfo, param_groupInterface, param_gdName, param_layerInfo, param_viewPosition) {
    import _root_.org.allbinary.game.layer.GDGameLayer.{NO_TILE_SURFACES as _, *}
    def NO_TILE_SURFACES : Array[Int] = _root_.org.allbinary.game.layer.GDGameLayer.NO_TILE_SURFACES

    //VelocityInterfaceCompositeInterface 
    val stringUtil : StringUtil = StringUtil.getInstance()

    val frameUtil : FrameUtil = FrameUtil.getInstance()

    //protected final NoDecimalTrigTable noDecimalTrigTable = NoDecimalTrigTable.getInstance();
    private val scaleFactorFactory : ScaleFactorFactory = ScaleFactorFactory.getInstance()

    //protected final int SCALE_FACTOR_VALUE = (scaleFactorFactory.DEFAULT_SCALE_VALUE / scaleFactorFactory.DEFAULT_SCALE_FACTOR) * 2 / 3;
    val SCALE_FACTOR : Int = this.scaleFactorFactory.DEFAULT_SCALE_FACTOR

    val SCALE_FACTOR2 : Int = this.SCALE_FACTOR * 2

    val quarterWidth : Int = (this.getHalfWidth() >> 1) - 1

    val quarterHeight : Int = (this.getHalfHeight() >> 1) - 1

    var combatBaseBehaviorP : CombatBaseBehavior = scala.compiletime.uninitialized

    var initIndexedAnimationInterfaceArrayP : Array[IndexedAnimation] = scala.compiletime.uninitialized

    var indexedAnimationInterfaceArrayP : Array[IndexedAnimation] = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY

    private var resetAnimationBehavior : ResetAnimationBehavior = scala.compiletime.uninitialized

    var velocityInterface : VelocityProperties = scala.compiletime.uninitialized

    //protected final BasicAccelerationProperties acceleration;
    var realX : Long = scala.compiletime.uninitialized

    var realY : Long = scala.compiletime.uninitialized

    private var dimensionalBehavior : GDTwodBehavior = scala.compiletime.uninitialized

    var gameLayerList : BasicArrayList = scala.compiletime.uninitialized

    var gameLayerDestroyedList : BasicArrayList = scala.compiletime.uninitialized

    var behaviorList : BasicArrayList = scala.compiletime.uninitialized

    var rectangleArrayOfArrays : Array[Array[Rectangle]] = scala.compiletime.uninitialized

    val linkedGDGameLayerList : BasicArrayList = new BasicArrayListD()

    var tileSurfaces : Array[Int] = GDGameLayer.NO_TILE_SURFACES

    private var spriteMask : GDGameLayer = this

    private var maskSource : Boolean = scala.compiletime.uninitialized

    private var assignment : Int = scala.compiletime.uninitialized

    private var maskAssignment : Int = scala.compiletime.uninitialized

    var bitmapText : GDBitmapText = GDBitmapText.EMPTY

    var rectanglePath : GDRectanglePath = GDRectanglePath.EMPTY

    var strokeSurface : GDStrokeSurface = GDStrokeSurface.EMPTY

    var abilities : GDAbilityBar = GDAbilityBar.EMPTY

    private var score_GDGameLayer : Double = scala.compiletime.uninitialized

    var viewControl : GDViewControl = GDViewControl.EMPTY

    var field : GDMarchingField = GDMarchingField.EMPTY

    var fieldMask : GDMarchingField = GDMarchingField.EMPTY

    private var barMaximum : Int = scala.compiletime.uninitialized

    private var barValue_GDGameLayer : Double = scala.compiletime.uninitialized

    var scrollView : GDScrollView = GDScrollView.EMPTY

    var buttonEffect : GDButtonEffect = GDButtonEffect.EMPTY

    private var styledText : GDRichText = GDRichText.NONE

    var pathOverlay : GDPathMotion = GDPathMotion.EMPTY

    var emitters : Array[GDParticleEmitter] = GDGameLayer.NO_EMITTERS

    var tiledImage : Boolean = scala.compiletime.uninitialized

    private var mirrored : Boolean = scala.compiletime.uninitialized

    private var unitWidth : Int = scala.compiletime.uninitialized

    private var fullWidth : Int = scala.compiletime.uninitialized

    private var panelMargins : Array[Int] = new Array[Int](0)

    private var panelTiled : Boolean = scala.compiletime.uninitialized

    var textureOffsetX : Double = scala.compiletime.uninitialized

    var textureOffsetY : Double = scala.compiletime.uninitialized

    var worldImage : Array[GDWorldImage] = GDGameLayer.NO_WORLD_IMAGE

    @volatile
    var recolorizer : GDRecolorizer = GDRecolorizer.EMPTY

    var skeleton : GDSkeletalSprite = GDSkeletalSprite.EMPTY

    var tiledScene : GDTiledScene = GDTiledScene.EMPTY

    var grid : GDMutableGrid = GDMutableGrid.EMPTY

    private var pathFrame_GDGameLayer : Boolean = scala.compiletime.uninitialized

    private var pathOriginX : Double = scala.compiletime.uninitialized

    private var pathOriginY : Double = scala.compiletime.uninitialized

    private var hasPathBox_GDGameLayer : Boolean = scala.compiletime.uninitialized

    private var pathLeft : Double = scala.compiletime.uninitialized

    private var pathTop : Double = scala.compiletime.uninitialized

    private var pathRight : Double = scala.compiletime.uninitialized

    private var pathBottom : Double = scala.compiletime.uninitialized

    private var sliderAngle : Int = scala.compiletime.uninitialized

    var viewOriginX : Int = scala.compiletime.uninitialized

    var renderView : GDRenderView = GDRenderView.EMPTY

    var lightMap : GDLightMap = GDLightMap.NONE

    var selector : GDLevelSelector = GDLevelSelector.NONE

    var minimap : GDMinimap = GDMinimap.NONE

    var chatBubble : GDChatBubble = GDChatBubble.NONE

    var viewOriginY : Int = scala.compiletime.uninitialized

    var viewZoom : Double = 1.0

    private var spriteRasterWidth : Int = scala.compiletime.uninitialized

    private var spriteRasterHeight : Int = scala.compiletime.uninitialized

    private var projectWidth : Boolean = scala.compiletime.uninitialized

    // Keep the layer flag separate from visibility set by individual Hide / Show events.
    var titleMenu : GDTitleMenu = GDTitleMenu.EMPTY

    var upgradePicker : GDUpgradePicker = GDUpgradePicker.EMPTY

    var gamepadTester : Array[GDGamepadTester] = GDGamepadTester.NONE

    var weaponHud : GDWeaponHud = GDWeaponHud.EMPTY

    var characterSelector : GDCharacterSelector = GDCharacterSelector.EMPTY

    var questPanel : GDQuestUI.Panel = GDQuestUI.Panel.EMPTY

    var gameOverDialog : GDGameOverDialog = GDGameOverDialog.EMPTY

    var dialogueBox : GDDialogueBox = GDDialogueBox.EMPTY

    var transition : Array[GDFlashTransition] = GDFlashTransition.NONE

    var dialog : GDSettingsDialog = GDSettingsDialog.EMPTY

    var shop : GDShopDialog = GDShopDialog.EMPTY

    var floatingLabel : String = ""

    @volatile
    var sceneLayerVisible : Boolean = true

    var gdObject : GDObject = scala.compiletime.uninitialized

    var primitiveDrawing : Animation = scala.compiletime.uninitialized

    var scalableProcessor : ScalableBaseProcessor = ScalableBaseProcessor.getInstance()

    var moveProcessor : Processor = new MoveProcessor(this)

    var processor : Processor = this.moveProcessor

    var velocityBehavior : VelocityBehaviorBase = DragVelocityBehavior.instance

    //    private float lastScaleY = 1;
    private var centeredTextBox : Boolean = scala.compiletime.uninitialized

    private var textChangeListener : TextChangeListener = new GDTextChangeListener(this)

    //}
    private var placementX : Int = scala.compiletime.uninitialized

    private var placementY : Int = scala.compiletime.uninitialized

    private var hasPlacement : Boolean = scala.compiletime.uninitialized

    private var timedAnimation : Int = -1

    var animationPaused : Boolean = scala.compiletime.uninitialized

    private var pausedFrame : Int = scala.compiletime.uninitialized

    private var singleFrameElapsed : Long = scala.compiletime.uninitialized

    private var singleFrameDuration : Int = scala.compiletime.uninitialized

    var textEntryActive : Boolean = scala.compiletime.uninitialized

    var textEntryValue : String = ""

    //Constructor
    {
        val primitiveDrawing : Animation = param_primitiveDrawing
        val gameLayerList : BasicArrayList = param_gameLayerList
        val gameLayerDestroyedList : BasicArrayList = param_gameLayerDestroyedList
        val behaviorList : BasicArrayList = param_behaviorList
        val velocityInterface : VelocityProperties = param_velocityInterface
        val remoteInfo : RemoteInfo = param_remoteInfo
        val groupInterface : Array[Group] = param_groupInterface
        val gdName : String = param_gdName
        val animationInterfaceFactoryInterfaceArray : Array[AnimationInterfaceFactoryInterface] = param_animationInterfaceFactoryInterfaceArray
        val proceduralAnimationInterfaceFactoryInterfaceArray : Array[BasicAnimationInterfaceFactoryInterface] = param_proceduralAnimationInterfaceFactoryInterfaceArray
        val layerInfo : Rectangle = param_layerInfo
        val rectangleArrayOfArrays : Array[Array[Rectangle]] = param_rectangleArrayOfArrays
        val viewPosition : ViewPosition = param_viewPosition
        val gdObject : GDObject = param_gdObject
        val animationBehavior : GDAnimationBehaviorBase = param_animationBehavior
        val rotationAdjustment : Boolean = param_rotationAdjustment
        //            );
        this.primitiveDrawing = primitiveDrawing
        this.gameLayerList = gameLayerList
        this.gameLayerDestroyedList = gameLayerDestroyedList
        this.behaviorList = behaviorList
        this.gdObject = gdObject
        this.animationPaused = false
        this.projectWidth = false
        //new VelocityProperties(3200, 3200);
        this.velocityInterface = velocityInterface
        /*                 this.acceleration = new BasicAccelerationProperties(                 this.velocityInterface.getMaxForwardVelocity() / 12,                 -this.velocityInterface.getMaxReverseVelocity() / 12                 );         */
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        this.initPosition()
        // would allocate a second image (and a native SWT handle) for each tile.
        this.worldImage = gdObject.sharedFrame
        val factories : Array[AnimationInterfaceFactoryInterface] = (if (this.worldImage.length == 0) animationInterfaceFactoryInterfaceArray else GDGameLayer.SHARED_FRAME_FACTORY)
        val size : Int = factories.length
        val spriteProjection : GDCameraProjection = GDCameraProjection.getInstance()
        val rasterLimit : Int = (if (AndroidUtil.isAndroid()) GDGameLayer.MAX_ANDROID_SPRITE_EDGE else Integer.MAX_VALUE)
        val targetWidth : Int = this.gdObject.Width(NullGraphics.NULL_GRAPHICS)
        val targetHeight : Int = this.gdObject.Height(NullGraphics.NULL_GRAPHICS)
        val longestSide : Int = Math.max(targetWidth, targetHeight)
        // the bitmap passed to the animation factory uses a smaller backing raster.
        if (((longestSide > rasterLimit) && (targetWidth > 0)) && (targetHeight > 0)) {
            this.spriteRasterWidth = Math.max(1, ((targetWidth.toLong * rasterLimit) / longestSide).toInt)
            this.spriteRasterHeight = Math.max(1, ((targetHeight.toLong * rasterLimit) / longestSide).toInt)
        } else {
            this.spriteRasterWidth = 0
            this.spriteRasterHeight = 0
        }

        {
            var index : Int = 0
            while (index < size) {
                val animationName : String = this.gdObject.getAnimationFromIndex(index)
                val scaleProperties : ScaleProperties = new ScaleProperties()
                scaleProperties.scaleX = this.gdObject.initScaleX * this.gdObject.customScale
                scaleProperties.scaleY = this.gdObject.initScaleY * this.gdObject.customScale
                scaleProperties.scaleWidth = (if (this.spriteRasterWidth > 0) this.spriteRasterWidth else targetWidth)
                scaleProperties.scaleHeight = (if (this.spriteRasterHeight > 0) this.spriteRasterHeight else targetHeight)
                if (((this.spriteRasterWidth == 0) && (animationName ne StringUtil.getInstance().EMPTY_STRING)) && (animationName.indexOf(GDGameLayer.HACK_ANIMATION_NAME) >= 0)) {
                    scaleProperties.shouldScale = true
                }
                // Keep the configured font size independent of the input area height.
                if (!(factories(index).isInstanceOf[CustomTextBoxIndexedAnimationFactory])) {
                    factories(index).setInitialScale(scaleProperties)
                }
                index += 1
            }
        }
        this.initIndexedAnimationInterfaceArrayP = animationBehavior.init(this.gdObject, factories)

        {
            val array_N108797 = this.initIndexedAnimationInterfaceArrayP
            var index_N108797 : Int = 0
            while (index_N108797 < array_N108797.length) {
                val animation : IndexedAnimation = array_N108797(index_N108797)
                index_N108797 += 1
                spriteProjection.prepareSprite(animation)
            }
        }
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP)
        //logUtil.putF(new StringMaker().append(this.gdObject.name).append(" s: ").appendint(this.initIndexedAnimationInterfaceArray[0].getSize()).append(" rotationAdjustment: ").appendboolean(rotationAdjustment).toString(), this, commonStrings.CONSTRUCTOR);
        if ((this.initIndexedAnimationInterfaceArrayP(0).getSize() >= 90) && rotationAdjustment) {
            this.resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance()
        } else {
            this.resetAnimationBehavior = ResetAnimationBehavior.getInstance()
        }
        animationBehavior.add(this)
        var dimensionalBehavior : GDTwodBehavior = null
        if ((this.initIndexedAnimationInterfaceArrayP.length > 0) && this.initIndexedAnimationInterfaceArrayP(0).isThreed()) {
            dimensionalBehavior = new GDThreedBehavior(animationBehavior, this.initIndexedAnimationInterfaceArrayP.asInstanceOf[Array[RotationAnimation]])
        } else {
            //            } else {
            dimensionalBehavior = new GDTwodBehavior(animationBehavior)
        }
        this.dimensionalBehavior = dimensionalBehavior
        this.combatBaseBehaviorP = new CombatBaseBehavior(DamageableBaseBehavior.getInstance(), new GDDestroyableSimpleBehavior(this))
        //logUtil.put(this.toString(), this, commonStrings.CONSTRUCTOR);
        this.dimensionalBehavior.reset(this, gdObject)
        this.rectangleArrayOfArrays = rectangleArrayOfArrays
    }

    def clipToSprite(source : GDGameLayer, anchorX : Double, anchorY : Double) : Unit = {
        if (source eq this) {
            return
        }
        this.spriteMask = source
        this.maskAssignment = source.assignment
        source.maskSource = true
        source.gdObject.maskAnchorX = anchorX
        source.gdObject.maskAnchorY = anchorY
    }

    def initPathDrawing(absolute : Boolean, fill : Int, outline : Int, thickness : Int) : Unit = {
        this.initPathDrawing(absolute, fill, outline, thickness, true)
    }

    def initPathDrawing(absolute : Boolean, fill : Int, outline : Int, thickness : Int, clearBetweenFrames : Boolean) : Unit = {
        val drawing : GDPrimitiveDrawing = new GDPrimitiveDrawing()
        drawing.clearBetweenFrames = clearBetweenFrames
        drawing.absolute = absolute
        drawing.color(true, fill)
        drawing.color(false, outline)
        drawing.outlineSize = thickness
        this.primitiveDrawing = drawing
    }

    def initRectanglePath(width : Double, height : Double, horizontal : Double, vertical : Double, clockwise : Boolean, corner : String, easing : String) : Unit = {
        this.rectanglePath = new GDRectanglePath(this, width, height, horizontal, vertical, clockwise, corner, easing)
    }

    def initAbilityBar(atlas : String, names : String, width : Int, height : Int, x : Int, y : Int, size : Int, spacing : Int, vertical : Boolean, keys : Boolean) : Unit = {
        this.abilities = new GDAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys)
        this.gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
    }

    def control() : GDViewControl = {
        if (this.viewControl eq GDViewControl.EMPTY) {
            this.viewControl = new GDViewControl()
        }
        return this.viewControl
    }

    def initField(width : Int, height : Int, cellWidth : Int, cellHeight : Int) : Unit = {
        this.field = new GDMarchingField(width, height, cellWidth, cellHeight)
    }

    def initResourceBar(maximum : Int, value : Double) : Unit = {
        this.barMaximum = maximum
        this.setBarValue(value)
    }

    def barValue() : Double = {
        return this.barValue_GDGameLayer
    }

    def setBarValue(value : Double) : Unit = {
        this.barValue_GDGameLayer = Math.max(0, Math.min(value, this.barMaximum))
        val frame : Int = Math.round(this.barValue_GDGameLayer).toInt
        if (this.gdObject.setAnimationByIndex(frame)) {
            this.resetAnimation()
        }
    }

    def score() : Double = {
        return this.score_GDGameLayer
    }

    def setScore(value : Double) : Unit = {
        this.score_GDGameLayer = value
        this.bitmapText.setText("@" + ((if (value == value.toLong) _root_.java.lang.Long.toString(value.toLong) else _root_.java.lang.Double.toString(value))))
    }

    def initScore(asset : String, metrics : String, width : Int, height : Int, rgb : Int, value : Double) : Unit = {
        this.initBitmapText(asset, metrics, 1.0, 0, 0xffffff, "")
        this.bitmapText.colorGlyphs("0123456789-.", rgb)
        this.gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
        this.setScore(value)
    }

    def initScrollView(asset : String, width : Int, height : Int, track : Int, thumb : Int) : Unit = {
        this.scrollView = new GDScrollView(asset, width, height, track, thumb)
        this.gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
    }

    def textStyle() : GDRichText = {
        if (this.styledText eq GDRichText.NONE) {
            this.styledText = new GDRichText()
        }
        return this.styledText
    }

    def setTextGeometry(width : Int, height : Int) : Unit = {
        this.gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
    }

    def initBitmapText(image : String, metrics : String, scale : Double, wrap : Int, tint : Int, initial : String) : Unit = {
        if (this.bitmapText eq GDBitmapText.EMPTY) {
            this.bitmapText = new GDBitmapText(image, metrics, scale, wrap, tint, initial)
        }
    }

    def reflect(source : GDGameLayer, x : Int, y : Int, opacity : Int) : Unit = {
        this.mirrored = true
        val original : GDObject = source.gdObject
        this.gdObject.zOrder = original.zOrder - 1
        this.setPosition(x, y, this.gdObject.zOrder)
        this.gdObject.opacity = Math.max(0, Math.min(255, opacity))
        this.gdObject.scaleX = original.scaleX
        if (original.animation < this.initIndexedAnimationInterfaceArrayP.length) {
            this.gdObject.animation = original.animation
            this.initIndexedAnimationInterfaceArrayP(original.animation).setFrame(source.initIndexedAnimationInterfaceArrayP(original.animation).getFrame())
        }
        this.gdObject.setAngle((-original.Angle()).toShort, this)
        this.updateGDObject(0)
    }

    def configureUnits(unitWidth : Int, width : Int, height : Int) : Unit = {
        if (this.unitWidth == 0) {
            this.unitWidth = unitWidth
            this.fullWidth = width
            this.gdObject.updateSize(width, height)
        }
    }

    def setUnits(value : Double) : Unit = {
        if (this.unitWidth > 0) {
            this.gdObject.updateSize(Math.max(0, Math.min(this.fullWidth, value * this.unitWidth)).toInt, this.gdObject.height)
        }
    }

    def configurePanel(left : Int, top : Int, right : Int, bottom : Int, tiled : Boolean) : Unit = {
        if (this.panelMargins.length == 0) {
            this.panelMargins = Array[Int](left, top, right, bottom)
            this.panelTiled = tiled
        }
    }

    def initGrid(image : String, atlas : String, columns : Int, rows : Int, size : Int, cells : String, solid : String) : Unit = {
        this.worldImage = Array[GDWorldImage](new GDWorldImage(image))
        this.grid = new GDMutableGrid(this, atlas, columns, rows, size, cells, solid)
    }

    def initTiledScene(image : String, map : String, mode : String, index : Int, fps : Double, speed : Double) : Unit = {
        this.worldImage = Array[GDWorldImage](new GDWorldImage(image))
        this.tiledScene = new GDTiledScene(map, mode, index, fps, speed)
    }

    def pathBox(x1 : Int, y1 : Int, x2 : Int, y2 : Int) : Unit = {
        val sx : Double = Math.abs(this.gdObject.scaleX)
        val sy : Double = Math.abs(this.gdObject.scaleY)
        this.pathLeft = (Math.min(x1, x2) - this.pathOriginX) * sx
        this.pathTop = (Math.min(y1, y2) - this.pathOriginY) * sy
        this.pathRight = (Math.max(x1, x2) - this.pathOriginX) * sx
        this.pathBottom = (Math.max(y1, y2) - this.pathOriginY) * sy
        this.hasPathBox_GDGameLayer = true
    }

    def hasPathBox() : Boolean = {
        return this.hasPathBox_GDGameLayer && (this.gdObject.Angle() == 0)
    }

    def pathContact(other : GDGameLayer) : Boolean = {
        return ((((this.getXP() + this.pathRight) >= (other.getXP() + other.pathLeft)) && ((other.getXP() + other.pathRight) >= (this.getXP() + this.pathLeft))) && ((this.getYP() + this.pathBottom) >= (other.getYP() + other.pathTop))) && ((other.getYP() + other.pathBottom) >= (this.getYP() + this.pathTop))
    }

    def hasPathOrigin() : Boolean = {
        return this.pathFrame_GDGameLayer && ((this.pathOriginX != 0) || (this.pathOriginY != 0))
    }

    def spriteOriginX() : Int = {
        return Math.round(this.pathOriginX * Math.abs(this.gdObject.scaleX)).toInt
    }

    def spriteOriginY() : Int = {
        return Math.round(this.pathOriginY * Math.abs(this.gdObject.scaleY)).toInt
    }

    def pathContains(x : Int, y : Int) : Boolean = {
        val sx : Double = Math.abs(this.gdObject.scaleX)
        val sy : Double = Math.abs(this.gdObject.scaleY)
        val dx : Double = (x - this.getXP()) + (this.pathOriginX * sx)
        val dy : Double = (y - this.getYP()) + (this.pathOriginY * sy)
        return (((dx >= 0) && (dx < (this.gdObject.width * sx))) && (dy >= 0)) && (dy < (this.gdObject.height * sy))
    }

    def pathFrame(frame : Array[GDWorldImage], originX : Double, originY : Double) : Unit = {
        this.hasPathBox_GDGameLayer = false
        this.worldImage = frame
        this.pathFrame_GDGameLayer = true
        this.pathOriginX = originX
        this.pathOriginY = originY
    }

    def setSliderAngle(angle : Int) : Unit = {
        this.sliderAngle = (if (GDCameraProjection.getInstance().supportsSliderRotation()) angle else 0)
    }

    def sliderCoordinate(x : Int, y : Int, horizontal : Boolean) : Int = {
        if (this.sliderAngle == 0) {
            return (if (horizontal) x else y)
        }
        val centerX : Double = (this.getXP() + this.getX2()) * 0.5
        val centerY : Double = (this.getYP() + this.getY2()) * 0.5
        val angle : Double = Math.toRadians(this.sliderAngle)
        val dx : Double = x - centerX
        val dy : Double = y - centerY
        return Math.round((if (horizontal) (centerX + (dx * Math.cos(angle))) + (dy * Math.sin(angle)) else (centerY - (dx * Math.sin(angle))) + (dy * Math.cos(angle)))).toInt
    }

    def initSelector(resource : String, total : Int, unlocked : Int, showStars : Boolean, positions : Array[Int]) : Unit = {
        if (this.selector eq GDLevelSelector.NONE) {
            this.selector = new GDLevelSelector(resource, total, unlocked, showStars, positions)
        }
    }

    def beginMap(follow : Boolean, round : Boolean, rotate : Boolean, padding : Double, range : Double, speed : Double, left : Double, top : Double, areaWidth : Double, areaHeight : Double, shiftX : Int, shiftY : Int, elapsed : Long) : Unit = {
        if (this.minimap eq GDMinimap.NONE) {
            this.minimap = new GDMinimap()
        }
        this.minimap.begin(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
    }

    def configureCharacterSelector(labels : Array[String], bounds : Array[Int], animations : Array[Array[String]]) : Unit = {
        this.gdObject.updateSize(bounds(0), bounds(1))
        this.updateSize()
        this.characterSelector = new GDCharacterSelector(labels, bounds, animations)
    }

    def configureWeaponHud(width : Int, height : Int, hotkeys : Boolean) : Unit = {
        this.gdObject.width = width
        this.gdObject.height = height
        this.weaponHud = new GDWeaponHud(width, height, hotkeys)
    }

    def configureUpgradePicker(title : String, subtitle : String, rerollText : String, rerolls : Int, spacing : Int, pause : Boolean, darken : Boolean, escape : Boolean) : Unit = {
        this.upgradePicker = new GDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
    }

    class MoveProcessor(param_gameLayer : GDGameLayer) extends Processor {

        private[GDGameLayer] var gameLayer : GDGameLayer = scala.compiletime.uninitialized

        //Constructor
        {
            val gameLayer : GDGameLayer = param_gameLayer
            this.gameLayer = gameLayer
        }

        override def processt(timeDelta : Long) : Unit = {
            this.gameLayer.move()
        }

    }

    class MoveAndUpdateProcessor(param_gameLayer : GDGameLayer) extends Processor {

        private[GDGameLayer] var gameLayer : GDGameLayer = scala.compiletime.uninitialized

        //Constructor
        {
            val gameLayer : GDGameLayer = param_gameLayer
            this.gameLayer = gameLayer
        }

        override def processt(timeDelta : Long) : Unit = {
            this.gameLayer.move()
            this.gameLayer.updateGDObject(timeDelta)
        }

    }

    def configureCenteredText(width : Int, height : Int) : Unit = {
        this.centeredTextBox = true
        this.gdObject.width = width
        this.gdObject.height = height
        this.updateSize()
    }

    def hitTop() : Int = {
        return this.getYP() - ((if (this.centeredTextBox) this.gdObject.height / 2 else 0))
    }

    def hitBottom() : Int = {
        return this.getY2() - ((if (this.centeredTextBox) this.gdObject.height / 2 else 0))
    }

    def configureTextBackdrop(resource : String) : Unit = {
        GDCameraProjection.getInstance().textBackdrop(this, resource)
    }

    class GDTextChangeListener(param_gameLayer : GDGameLayer) extends TextChangeListener {

        private[GDGameLayer] var gameLayer : GDGameLayer = scala.compiletime.uninitialized

        //Constructor
        {
            val gameLayer : GDGameLayer = param_gameLayer
            this.gameLayer = gameLayer
        }

        override def onMeasure() : Unit = {
            if (!this.gameLayer.centeredTextBox) {
                this.gameLayer.onMeasure()
            }
        }

    }

    def hasCollisionMask() : Boolean = {
        if (((this.rectangleArrayOfArrays != null) && (this.rectangleArrayOfArrays.length > 0)) && (this.rectangleArrayOfArrays(0).length > 0)) {
            return true
        } else {
            return false
        }
        throw new IllegalStateException()
    }

    def setGDObject(gdObject : GDObject) : Unit = {
        this.assignment += 1
        this.gamepadTester = GDGamepadTester.NONE
        this.strokeSurface = GDStrokeSurface.EMPTY
        if (this.skeleton ne GDSkeletalSprite.EMPTY) {
            this.skeleton = GDSkeletalSprite.EMPTY
            this.worldImage = GDGameLayer.NO_WORLD_IMAGE
        }
        this.spriteMask = this
        this.maskSource = false
        val size : Int = this.initIndexedAnimationInterfaceArrayP.length

        {
            var index : Int = 0
            while (index < size) {
                this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP(index))
                this.initIndexedAnimationInterfaceArrayP(index).setFrame(this.frameUtil.getFrameForAngle((0).toShort, 1))
                index += 1
            }
        }
        //gdObject.setAngle(this.gdObject.angle);
        gdObject.angleP = this.gdObject.angleP
        this.dimensionalBehavior.getAnimationBehavior().setAnimationArray(this.initIndexedAnimationInterfaceArrayP)
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP)
        this.dimensionalBehavior.reset(this, gdObject)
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

    //    }
    override def set(gl : GL) : Unit = {
        val size : Int = this.initIndexedAnimationInterfaceArrayP.length
        var openGLSurfaceChangedInterface : OpenGLSurfaceChangedInterface = null

        {
            var index : Int = 0
            while (index < size) {
                openGLSurfaceChangedInterface = this.initIndexedAnimationInterfaceArrayP(index).asInstanceOf[OpenGLSurfaceChangedInterface]
                openGLSurfaceChangedInterface.set(gl)
                index += 1
            }
        }
    }

    def getVelocityProperties() : VelocityProperties = {
        return this.velocityInterface
    }

    def setRotation(angleAdjustment : Short) : Unit = {
        this.dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment)
    }

    def getInitIndexedAnimationInterfaceArray() : Array[IndexedAnimation] = {
        return this.initIndexedAnimationInterfaceArrayP
    }

    def setIndexedAnimationInterfaceArray(animationInterface : Array[IndexedAnimation]) : Unit = {
        this.indexedAnimationInterfaceArrayP = animationInterface
    }

    def getIndexedAnimationInterfaceArray() : Array[IndexedAnimation] = {
        return this.indexedAnimationInterfaceArrayP
    }

    def getIndexedAnimationInterface() : IndexedAnimation = {
        return this.indexedAnimationInterfaceArrayP(this.gdObject.animation)
    }

    //    }
    def getCombatBaseBehavior() : CombatBaseBehavior = {
        return this.combatBaseBehaviorP
    }

    override def damage(damage : Int, damageType : Int) : Unit = {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType)
    }

    override def getDamage(damageType : Int) : Int = {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType)
    }

    override def isDestroyed() : Boolean = {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed()
    }

    def setDestroyed(destroyed : Boolean) : Unit = {
        //super.setDestroyed(destroyed);
        this.gameLayerList.remove(this)
        this.gameLayerDestroyedList.add(this)
        //logUtil.putF(this.toString(), this, "setDestroyed");
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed)
    }

    //    private final String MOVE = "move";
    override def move() : Unit = {
        //super.move(dx, dy);
        val velocityX : Long = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled()
        val velocityY : Long = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled()
        //final long priorRealY = this.realY;
        this.realX = this.realX + velocityX
        this.realY = this.realY + velocityY
        val scaleFactorValue : Int = this.scaleFactorFactory.DEFAULT_SCALE_VALUE
        val x : Int = (this.realX / scaleFactorValue).toInt
        val y : Int = (this.realY / scaleFactorValue).toInt
        //        }
        super.setPosition(x, y, this.z)
    }

    def isMovingX() : Int = {
        return (this.velocityInterface.getVelocityXBasicDecimalP().getScaled() / this.SCALE_FACTOR).toInt
    }

    def isMovingY() : Int = {
        return (this.velocityInterface.getVelocityYBasicDecimalP().getScaled() / this.SCALE_FACTOR).toInt
    }

    override def setPosition(x : Int, y : Int, z : Int) : Unit = {
        super.setPosition(x, y, z)
        val scaleFactorValue : Int = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE
        this.realX = x * scaleFactorValue
        this.realY = y * scaleFactorValue
    }

    //RuntimeObject.cpp
    def AddForceUsingPolarCoordinates(angle : Double, length : Double, clearing : Double) : Unit = {
        this.AddForceUsingPolarCoordinates(angle.toFloat, length.toFloat, clearing.toFloat)
    }

    def AddForceUsingPolarCoordinates(angle : Float, length : Float, clearing : Float) : Unit = {
        //this.gdObject.updateSinceSetAngle = true;
        var adjustedAngle : Short = angle.toShort

        {
            while (adjustedAngle > 359) {
                adjustedAngle = (adjustedAngle - 360).toShort
            }
        }

        {
            while (adjustedAngle < 0) {
                adjustedAngle = (adjustedAngle + 360).toShort
            }
        }
        //angle *= Math.PI / 180.0;
        this.gdObject.forceAngle = adjustedAngle.toInt
        this.velocityInterface.setVelocityi(length.toLong * this.SCALE_FACTOR2, adjustedAngle.toInt, 0)
        //TWB - The ChangePlan might cause this logic instead.
        if (clearing == 1) {
            if (this.processor eq this.moveProcessor) {
                this.processor = new MoveAndUpdateProcessor(this)
            }
        }
    }

    def linearVelocityAngle() : Int = {
        val vx : Long = this.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
        val vy : Long = this.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
        return Math.round(Math.toDegrees(Math.atan2(vy, vx))).toInt
    }

    def StopForce() : Unit = {
        this.velocityInterface.setVelocityi(0, 0, 0)
    }

    def AddForce(x : Double, y : Double) : Unit = {
        this.AddForce(Math.round(x).toInt, Math.round(y).toInt)
    }

    def AddForce(x : Int, y : Int) : Unit = {
        this.velocityInterface.getVelocityXBasicDecimalP().setint(x * this.SCALE_FACTOR2)
        this.velocityInterface.getVelocityYBasicDecimalP().setint(y * this.SCALE_FACTOR2)
    }

    def rememberPlacement() : Unit = {
        this.placementX = this.gdObject.xP
        this.placementY = this.gdObject.yP
        this.hasPlacement = true
    }

    def restorePlacement() : Unit = {
        if (this.titleMenu ne GDTitleMenu.EMPTY) {
            this.titleMenu.reset(this)
        }
        if (this.upgradePicker ne GDUpgradePicker.EMPTY) {
            this.upgradePicker.reset()
        }
        if (this.characterSelector ne GDCharacterSelector.EMPTY) {
            this.characterSelector.reset()
        }
        if (this.gameOverDialog ne GDGameOverDialog.EMPTY) {
            this.gameOverDialog.reset()
        }
        if (this.dialogueBox ne GDDialogueBox.EMPTY) {
            this.dialogueBox.reset()
        }
        this.transition = GDFlashTransition.NONE
        this.textEntryActive = false
        this.textEntryValue = ""
        if (this.dialog ne GDSettingsDialog.EMPTY) {
            this.dialog.reset(this)
        }
        if (this.shop ne GDShopDialog.EMPTY) {
            this.shop.reset(this)
        }
        this.floatingLabel = ""
        if (this.hasPlacement) {
            this.gdObject.setX(this.placementX)
            this.gdObject.setY(this.placementY)
            this.updatePosition()
        }
    }

    def updatePosition() : Unit = {
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
    }

    def updateSize() : Unit = {
        this.setWidth(this.gdObject.width)
        this.setHeight(this.gdObject.height)
    }

    def process(timeDelta : Long) : Unit = {
        this.processor.processt(timeDelta)
    }

    def updateGDObject(timeDelta : Long) : Unit = {
        //this.gdObject.y = this.y;
        this.gdObject.setX(this.x)
        this.gdObject.setY(this.y)
        this.updateRotation(timeDelta)
        var opacity : Int = this.gdObject.opacity.toInt
        if (opacity < 0) {
            opacity = 0
        }
        val size : Int = this.initIndexedAnimationInterfaceArrayP.length

        {
            var index : Int = 0
            while (index < size) {
                //logUtil.put(this.getName(), this, "updateGDObject2");
                this.initIndexedAnimationInterfaceArrayP(index).setAlpha(opacity)
                this.scalableProcessor.process(this, this.initIndexedAnimationInterfaceArrayP(index))
                if (this.gdObject.basicColor ne BasicColorFactory.getInstance().NULL_COLOR) {
                    //logUtil.put("setBasicColor: " + this.gdObject.basicColor, this, "updateGDObject");
                    this.initIndexedAnimationInterfaceArrayP(index).changeBasicColor(this.gdObject.basicColor)
                }
                index += 1
            }
        }
    }

    def hasAnimationEnded() : Boolean = {
        val current : IndexedAnimation = this.initIndexedAnimationInterfaceArrayP(this.gdObject.animation)
        return GDIndividualAnimationBehavior.hasAnimationEnded(current)
    }

    private def resetFrameTime(animation : IndexedAnimation) : Unit = {
        if (animation.getAnimationBehavior().isInstanceOf[IndexedAnimationBehavior]) {
            val behavior : IndexedAnimationBehavior = animation.getAnimationBehavior().asInstanceOf[IndexedAnimationBehavior]
            behavior.elapsedTime = 0
        }
    }

    def pauseAnimation() : Unit = {
        this.pausedFrame = this.getIndexedAnimationInterface().getFrame()
        this.animationPaused = true
    }

    def changeFrame(frame : Int) : Unit = {
        this.getIndexedAnimationInterface().setFrame(frame)
        this.pausedFrame = frame
    }

    def advanceSingleFrame(delta : Long, duration : Int) : Unit = {
        if (this.timedAnimation != this.gdObject.animation) {
            this.timedAnimation = this.gdObject.animation
            this.singleFrameElapsed = 0
        }
        this.singleFrameDuration = duration
        if ((!this.animationPaused && (duration >= 0)) && (this.singleFrameElapsed < duration)) {
            this.singleFrameElapsed += Math.round(delta * Math.abs(this.gdObject.timeScale.toDouble))
        }
    }

    def singleFrameEnded() : Boolean = {
        if (this.timedAnimation != this.gdObject.animation) {
            return false
        }
        return (this.singleFrameDuration >= 0) && (this.singleFrameElapsed >= this.singleFrameDuration)
    }

    def resetAnimation() : Unit = {
        this.pausedFrame = 0
        this.timedAnimation = -1
        this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP(this.gdObject.animation))
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation)
    }

    def animate(timeDelta : Long) : Unit = {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100)
        if (this.gdObject.video ne GDVideoTimeline.EMPTY) {
            val clip : GDVideoTimeline = this.gdObject.video
            clip.advance(timeDelta)
            this.gdObject.animation = clip.strip()
            this.changeFrame(clip.offset())
        } else if (this.animationPaused) {
            // Lazy image loading can replace an animation after its frame was selected.
            val current : IndexedAnimation = this.getIndexedAnimationInterface()
            if (((current.getFrame() != this.pausedFrame) && (this.pausedFrame >= 0)) && (this.pausedFrame < current.getSize())) {
                current.setFrame(this.pausedFrame)
            }
        } else {
            this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta)
        }
        this.primitiveDrawing.nextFrame()
    }

    def updateRotation(timeDelta : Long) : Unit = {
        this.dimensionalBehavior.updateRotation(this, timeDelta)
    }

    //    private float lastScaleY = Float.MIN_VALUE;
    def setScaleWidth(value : Float) : Unit = {
        this.gdObject.scaleX = value
        this.projectWidth = GDCameraProjection.getInstance().supportsWidthScale() && (this.scalableProcessor eq ScalableBaseProcessor.getInstance())
        if (!this.projectWidth) {
            this.setScalable()
            this.updateGDObject(0)
        }
        this.updateSize()
    }

    def setScalable() : Unit = {
        this.projectWidth = false
        //        }
        if (this.scalableProcessor eq ScalableBaseProcessor.getInstance()) {
            //logUtil.put("set maxscaleallowed 5", this, commonStrings.PROCESS);
            val size : Int = this.initIndexedAnimationInterfaceArrayP.length

            {
                var index : Int = 0
                while (index < size) {
                    this.initIndexedAnimationInterfaceArrayP(index).setMaxScale(5.0f, 5.0f)
                    index += 1
                }
            }
        }
        this.scalableProcessor = ScalableProcessor.getInstance()
    }

    def isDestination(gdGameLayer : GDGameLayer) : Boolean = {
        throw new RuntimeException()
    }

    def AnimationFrameCount() : Int = {
        return this.getIndexedAnimationInterface().getSize()
    }

    //private final String PAINT = "paint";
    override def paint(graphics : Graphics) : Unit = {
        this.paintView(graphics, this.viewOriginX, this.viewOriginY, false)
    }

    def paintView(graphics : Graphics, originX : Int, originY : Int, captured : Boolean) : Unit = {
        if (this.maskSource) {
            return
        }
        val source : GDGameLayer = this.spriteMask
        if (((source eq this) || !source.maskSource) || (source.assignment != this.maskAssignment)) {
            this.paintContents(graphics, originX, originY, captured)
            return
        }
        val mask : GDObject = source.gdObject
        val width : Int = Math.round(mask.width * Math.abs(mask.scaleX))
        val height : Int = Math.round(mask.height * Math.abs(mask.scaleY))
        if ((width <= 0) || (height <= 0)) {
            return
        }
        val x : Int = (source.getXP() - ((if (captured) originX else source.viewOriginX))) - Math.round(width * mask.maskAnchorX).toInt
        val y : Int = (source.getYP() - ((if (captured) originY else source.viewOriginY))) - Math.round(height * mask.maskAnchorY).toInt
        val clipX : Int = graphics.getClipX()
        val clipY : Int = graphics.getClipY()
        val clipWidth : Int = graphics.getClipWidth()
        val clipHeight : Int = graphics.getClipHeight()
        val projection : GDCameraProjection = GDCameraProjection.getInstance()
        val saved : Int = projection.clipViewport(graphics, x, y, width, height)
        try {
            this.paintContents(graphics, originX, originY, captured)
        } finally {
            projection.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight)
        }
    }

    private def paintContents(graphics : Graphics, originX : Int, originY : Int, captured : Boolean) : Unit = {
        if (!this.sceneLayerVisible) {
            return
        }
        if (this.transition.length != 0) {
            this.transition(0).paint(graphics)
            return
        }
        if (this.lightMap ne GDLightMap.NONE) {
            this.lightMap.paint(graphics)
            return
        }
        if (this.chatBubble ne GDChatBubble.NONE) {
            this.chatBubble.paint(graphics, this)
            return
        }
        try {
            super.paintFirst(graphics)
            //int y = this.y - quarterHeight;
            val viewPosition : ViewPositionBase = this.getViewPosition()
            val x : Int = viewPosition.getX() - originX
            val y : Int = viewPosition.getY() - originY
            if (this.strokeSurface ne GDStrokeSurface.EMPTY) {
                this.strokeSurface.paint(graphics, x, y)
                return
            }
            if ((!captured && (this.renderView ne GDRenderView.EMPTY)) && this.renderView.paint(graphics, x, y, this.gdObject.width, this.gdObject.height)) {
                return
            }
            //for (int index = 0; index < SIZE; index++) {
            val zoom : Double = (if (captured) 1.0 else this.viewZoom)
            val projection : GDCameraProjection = GDCameraProjection.getInstance()
            val widthScale : Float = (if (this.projectWidth) Math.abs(this.gdObject.scaleX) else 1.0f)
            if (widthScale == 0) {
                return
            }
            val spriteGraphics : Graphics = (if (widthScale == 1.0f) graphics else projection.scaleWidth(graphics, widthScale, x))
            if (this.mirrored) {
                projection.reflect(graphics, zoom, y, this.gdObject.height)
            } else if (zoom != 1.0) {
                projection.transform(graphics, zoom)
            }
            if (this.sliderAngle != 0) {
                projection.rotateSlider(graphics, zoom, this.sliderAngle, x + ((this.getX2() - this.getXP()) / 2), y + ((this.getY2() - this.getYP()) / 2))
            }
            // World images already include the opacity in their pixel data.
            val palette : GDRecolorizer = this.recolorizer
            val fade : Boolean = (this.gdObject.opacity < 255) && ((if (palette eq GDRecolorizer.EMPTY) this.worldImage.length == 0 else this.tiledImage || (this.panelMargins.length > 0)))
            val previousAlpha : Float = (if (fade) projection.beginOpacity(graphics, Math.max(0f, this.gdObject.opacity / 255f)) else 1f)
            try {
                if (this.field ne GDMarchingField.EMPTY) {
                    this.field.paintFill(graphics)
                }
                if ((this.fieldMask ne GDMarchingField.EMPTY) && (this.worldImage.length > 0)) {
                    this.fieldMask.paint(spriteGraphics, this.worldImage(0), x, y)
                    return
                }
                if (this.emitters.length != 0) {
                    this.emitters(0).paint(graphics, x, y)
                    return
                }
                if (this.pathOverlay ne GDPathMotion.EMPTY) {
                    this.pathOverlay.paint(this, graphics, x, y)
                }
                if (this.viewControl ne GDViewControl.EMPTY) {
                    this.viewControl.paint(graphics, x, y)
                    return
                }
                if (this.dialogueBox ne GDDialogueBox.EMPTY) {
                    this.dialogueBox.paint(graphics, x, y, this.gdObject.width, this.gdObject.height)
                    return
                }
                if (this.gameOverDialog ne GDGameOverDialog.EMPTY) {
                    this.gameOverDialog.paint(graphics, x, y, this.gdObject.width, this.gdObject.height)
                    return
                }
                if (this.questPanel ne GDQuestUI.Panel.EMPTY) {
                    this.questPanel.paint(graphics, x, y)
                    return
                }
                if (this.characterSelector ne GDCharacterSelector.EMPTY) {
                    this.characterSelector.paint(graphics, x, y)
                    return
                }
                if (this.weaponHud ne GDWeaponHud.EMPTY) {
                    this.weaponHud.paint(graphics, x, y, System.currentTimeMillis())
                    return
                }
                if (this.gamepadTester.length > 0) {
                    this.gamepadTester(0).paint(graphics, this, x, y)
                    return
                }
                if (this.upgradePicker ne GDUpgradePicker.EMPTY) {
                    this.upgradePicker.paint(graphics, x, y, this.gdObject.width, this.gdObject.height)
                    return
                }
                if (this.abilities ne GDAbilityBar.EMPTY) {
                    this.abilities.paint(graphics, x, y)
                    return
                }
                if ((this.buttonEffect ne GDButtonEffect.EMPTY) && this.buttonEffect.paint(graphics, x, y)) {
                    return
                }
                if (this.scrollView ne GDScrollView.EMPTY) {
                    this.scrollView.paint(graphics, x, y)
                    return
                }
                if ((this.styledText ne GDRichText.NONE) && this.styledText.paint(graphics, this, x, y)) {
                    this.primitiveDrawing.paintXY(graphics, x, y)
                } else if ((this.worldImage.length > 0) || (palette ne GDRecolorizer.EMPTY)) {
                    val image : GDWorldImage = (if (palette eq GDRecolorizer.EMPTY) this.worldImage(0) else palette.frame(this.gdObject.animation, this.getIndexedAnimationInterface().getFrame()))
                    if (this.pathFrame_GDGameLayer) {
                        val sx : Float = Math.abs(this.gdObject.scaleX)
                        val sy : Float = Math.abs(this.gdObject.scaleY)
                        image.draw(graphics, x - Math.round(this.pathOriginX * sx).toInt, y - Math.round(this.pathOriginY * sy).toInt, this.gdObject.Angle(), Math.round(this.gdObject.width * sx), Math.round(this.gdObject.height * sy))
                    } else if (this.panelMargins.length > 0) {
                        image.panel(graphics, x, y, this.gdObject.width, this.gdObject.height, this.panelMargins, this.panelTiled)
                    } else if (this.tiledImage) {
                        image.tile(graphics, x, y, this.gdObject.width, this.gdObject.height, Math.floor(this.textureOffsetX).toInt, Math.floor(this.textureOffsetY).toInt, this.gdObject.opacity.toInt)
                    } else {
                        val rgb : Int = (if (this.gdObject.basicColor eq BasicColorFactory.getInstance().NULL_COLOR) 0xffffff else this.gdObject.basicColor.intValue() & 0xffffff)
                        val opacity : Int = Math.max(0, Math.min(255, this.gdObject.opacity.toInt))
                        if ((((((((this.worldImage eq this.gdObject.sharedFrame) && (this.worldImage.length > 0)) && (palette eq GDRecolorizer.EMPTY)) && (rgb == 0xffffff)) && (opacity == 255)) && (this.gdObject.Angle() == 0)) && (this.gdObject.width == image.getSource().getWidth())) && (this.gdObject.height == image.getSource().getHeight())) {
                            // The graphics backend clips a full shared tile after applying the camera transform.
                            graphics.drawImage(image.getSource(), x, y, Graphics.LEFT | Graphics.TOP)
                        } else {
                            image.draw(graphics, x - this.skeleton.offsetX(this.gdObject.width), y - this.skeleton.offsetY(this.gdObject.height), this.gdObject.Angle(), this.gdObject.width, this.gdObject.height, (opacity << 24) | rgb)
                        }
                    }
                } else if (this.bitmapText eq GDBitmapText.EMPTY) {
                    if (this.centeredTextBox) {
                        val text : TextInterface = this.initIndexedAnimationInterfaceArrayP(0).asInstanceOf[TextInterface]
                        val textX : Int = x + ((this.gdObject.width - text.getWidth()) / 2)
                        val textY : Int = y - (text.getFontHeight() / 2)
                        this.indexedAnimationInterfaceArrayP(this.gdObject.animation).paintXY(spriteGraphics, textX, textY)
                    } else if (this.spriteRasterWidth > 0) {
                        val width : Int = this.gdObject.width
                        val height : Int = this.gdObject.height
                        val left : Int = spriteGraphics.getClipX()
                        val top : Int = spriteGraphics.getClipY()
                        val clipWidth : Int = spriteGraphics.getClipWidth()
                        val clipHeight : Int = spriteGraphics.getClipHeight()
                        val saved : Int = projection.clipViewport(spriteGraphics, x, y, width, height)
                        try {
                            val transformed : Boolean = projection.viewport(spriteGraphics, x, y, width.toFloat / this.spriteRasterWidth, height.toFloat / this.spriteRasterHeight)
                            this.indexedAnimationInterfaceArrayP(this.gdObject.animation).paintXY(spriteGraphics, (if (transformed) 0 else x), (if (transformed) 0 else y))
                        } finally {
                            projection.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight)
                        }
                    } else {
                        this.indexedAnimationInterfaceArrayP(this.gdObject.animation).paintXY(spriteGraphics, x, y)
                    }
                    this.primitiveDrawing.paintXY(graphics, x, y)
                } else if (this.gdObject.opacity > 0) {
                    this.bitmapText.paint(graphics, x, y)
                }
            } finally {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha)
                }
                if (((this.sliderAngle != 0) || this.mirrored) || (zoom != 1.0)) {
                    projection.transform(graphics, 1.0)
                }
            }
            if (this.titleMenu ne GDTitleMenu.EMPTY) {
                this.titleMenu.paint(graphics, x, y)
            }
            if (this.dialog ne GDSettingsDialog.EMPTY) {
                this.dialog.paint(graphics, x, y)
            }
            if (this.shop ne GDShopDialog.EMPTY) {
                this.shop.paint(graphics, x, y)
            }
            if (!this.floatingLabel.isEmpty()) {
                GDShopDialog.paintNotice(graphics, x, y, this.floatingLabel)
            }
            if (this.selector ne GDLevelSelector.NONE) {
                this.selector.paint(graphics, x, y)
            }
            if (this.minimap ne GDMinimap.NONE) {
                this.minimap.paint(graphics, x, y)
            }
            // A bitmap font's atlas dimensions are unrelated to the visible text.
            if (((!captured && !AndroidUtil.isAndroid()) && (this.bitmapText eq GDBitmapText.EMPTY)) && (this.worldImage.length == 0)) {
                this.paintDebug(graphics)
            }
        } catch {
            case e : Exception => {
                //logUtil.put(new StringMaker().append(this.getName()).append(" GDObject name: ").append(this.gdObject.name).toString(), this, "paint");
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e)
            }
        }
    }

    override def paintThreed(graphics : Graphics) : Unit = {
        if (!this.sceneLayerVisible) {
            return
        }
        try {
            val viewPosition : ViewPositionBase = this.getViewPosition()
            val x : Int = viewPosition.getX() - this.viewOriginX
            val y : Int = viewPosition.getY() - this.viewOriginY
            val z : Int = viewPosition.getZ()
            this.indexedAnimationInterfaceArrayP(this.gdObject.animation).paintThreedXYZ(graphics, x, y, z)
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z)
        } catch {
            case e : Exception => {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e)
            }
        }
    }

    //private final String E = "E";
    def paintPoints(graphics : Graphics) : Unit = {
    }

    //    private final String PLAYER = "player";
    def paintAngle(angle : Short, graphics : Graphics) : Unit = {
        var adjustedAngle : Int = angle
    }

    override def paintDebug(graphics : Graphics) : Unit = {
        if (!this.sceneLayerVisible) {
            return
        }
        //        graphics.drawRect(viewX - this.getHalfWidth(), viewY - this.getHalfHeight(), this.getWidth() * 2, this.getHeight() * 2);
        super.paintDebug(graphics)
        //        logUtil.put(stringBuilder.append(" c: ").append(EnemiesGDGameLayer.c).append(" r: ").append(EnemiesGDGameLayer.r).toString(), this, commonStrings.PROCESS);
        this.getCollidableInferface().paint(this, graphics)
    }

    //    public int r;
    def setBasicColor(basicColor : BasicColor) : Unit = {
        this.initIndexedAnimationInterfaceArrayP(0).setBasicColorP(basicColor)
    }

    def setBackgroundBasicColor(basicColor : BasicColor) : Unit = {
        this.initIndexedAnimationInterfaceArrayP(0).setBackgroundBasicColorP(basicColor)
    }

    def setText(value : Int) : Unit = {
        this.setText(Integer.toString(value))
    }

    def setText(text : String) : Unit = {
        val textInterface : TextInterface = (this.initIndexedAnimationInterfaceArrayP(0).asInstanceOf[TextInterface])
        if (text == null) {
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener)
        } else {
            textInterface.setTextWithOnMeasure(text, this.textChangeListener)
        }
    }

    def onMeasure() : Unit = {
        throw new RuntimeException()
    }

    def Text() : String = {
        if (this.textEntryActive) {
            return this.textEntryValue
        }
        val textInterface : TextInterface = (this.initIndexedAnimationInterfaceArrayP(0).asInstanceOf[TextInterface])
        return textInterface.getText()
    }

    def getDimensionalBehavior() : GDTwodBehavior = {
        return this.dimensionalBehavior
    }

    def setValue(value : Int) : Unit = {
        throw new RuntimeException()
    }

    def Value() : Int = {
        throw new RuntimeException()
    }

    override def toStringAppend(stringBuffer : StringMaker) : Unit = {
        super.toStringAppend(stringBuffer)
        if (this.dimensionalBehavior != null) {
            this.dimensionalBehavior.getAnimationBehavior().toString(this.gdObject, stringBuffer)
        }
        stringBuffer.append(this.gdObject.toString())
    }

    override def toString() : String = {
        val stringBuffer : StringMaker = new StringMaker()
        this.toStringAppend(stringBuffer)
        return stringBuffer.toString()
    }

}

object GDGameLayer {
    private val HACK_ANIMATION_NAME : String = "ttack"

    // Distinguish a regular sprite from a tile map that has no solid tiles.
    val NO_TILE_SURFACES : Array[Int] = new Array[Int](0)

    def rectangleCoordinate(owners : BasicArrayList, property : String) : Int = {
        if (owners.size() == 0) {
            return 0
        }
        val owner : GDGameLayer = owners.get(0).asInstanceOf[GDGameLayer]
        return Math.round(owner.rectanglePath.value(property)).toInt
    }

    private val NO_WORLD_IMAGE : Array[GDWorldImage] = new Array[GDWorldImage](0)

    private val SHARED_FRAME_FACTORY : Array[AnimationInterfaceFactoryInterface] = Array[AnimationInterfaceFactoryInterface](NullRotationAnimationFactory.getFactoryInstance())

    private val NO_EMITTERS : Array[GDParticleEmitter] = new Array[GDParticleEmitter](0)

    // One ARGB animation frame must fit within 16 MiB even for huge off-screen walls.
    private val MAX_ANDROID_SPRITE_EDGE : Int = 2048

}


