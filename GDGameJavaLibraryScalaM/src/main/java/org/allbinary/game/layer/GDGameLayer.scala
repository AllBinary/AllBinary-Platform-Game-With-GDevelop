/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary * * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. * * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. * * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.javax.microedition.khronos.opengles.GL
import _root_.javax.microedition.lcdui.Graphics
import _root_.javax.microedition.lcdui.NullGraphics
import _root_.org.allbinary.animation.Animation
import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.animation.NullIndexedAnimationFactory
import _root_.org.allbinary.animation.RotationAnimation
import _root_.org.allbinary.animation.text.TextChangeListener
import _root_.org.allbinary.canvas.Processor
import _root_.org.allbinary.game.combat.CombatBaseBehavior
import _root_.org.allbinary.game.combat.damage.DamageableBaseBehavior
import _root_.org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior
import _root_.org.allbinary.game.layout.GDObject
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
    import _root_.org.allbinary.game.layer.GDGameLayer.{*}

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

    var gdObject : GDObject = scala.compiletime.uninitialized

    var primitiveDrawing : Animation = scala.compiletime.uninitialized

    var scalableProcessor : ScalableBaseProcessor = ScalableBaseProcessor.getInstance()

    var moveProcessor : Processor = new MoveProcessor(this)

    var processor : Processor = this.moveProcessor

    var velocityBehavior : VelocityBehaviorBase = DragVelocityBehavior.instance

    private var textChangeListener : TextChangeListener = new GDTextChangeListener(this)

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
        //new VelocityProperties(3200, 3200);
        this.velocityInterface = velocityInterface
        /*                 this.acceleration = new BasicAccelerationProperties(                 this.velocityInterface.getMaxForwardVelocity() / 12,                 -this.velocityInterface.getMaxReverseVelocity() / 12                 );         */
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        this.initPosition()
        //logUtil.put(this.gdObject.toShortString(), this, commonStrings.CONSTRUCTOR);
        val size : Int = animationInterfaceFactoryInterfaceArray.length

        {
            var index : Int = 0
            while (index < size) {
                val animationName : String = this.gdObject.getAnimationFromIndex(index)
                val scaleProperties : ScaleProperties = new ScaleProperties()
                scaleProperties.scaleX = this.gdObject.initScaleX * this.gdObject.customScale
                scaleProperties.scaleY = this.gdObject.initScaleY * this.gdObject.customScale
                scaleProperties.scaleWidth = this.gdObject.Width(NullGraphics.NULL_GRAPHICS)
                scaleProperties.scaleHeight = this.gdObject.Height(NullGraphics.NULL_GRAPHICS)
                if ((animationName ne StringUtil.getInstance().EMPTY_STRING) && (animationName.indexOf(GDGameLayer.HACK_ANIMATION_NAME) >= 0)) {
                    scaleProperties.shouldScale = true
                }
                animationInterfaceFactoryInterfaceArray(index).setInitialScale(scaleProperties)
                index += 1
            }
        }
        this.initIndexedAnimationInterfaceArrayP = animationBehavior.init(this.gdObject, animationInterfaceFactoryInterfaceArray)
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

    //    private float lastScaleY = 1;
    class GDTextChangeListener(param_gameLayer : GDGameLayer) extends TextChangeListener {

        private[GDGameLayer] var gameLayer : GDGameLayer = scala.compiletime.uninitialized

        //Constructor
        {
            val gameLayer : GDGameLayer = param_gameLayer
            this.gameLayer = gameLayer
        }

        override def onMeasure() : Unit = {
            this.gameLayer.onMeasure()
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
        val size : Int = this.initIndexedAnimationInterfaceArrayP.length

        {
            var index : Int = 0
            while (index < size) {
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

    def StopForce() : Unit = {
        this.velocityInterface.setVelocityi(0, 0, 0)
    }

    def AddForce(x : Int, y : Int) : Unit = {
        this.velocityInterface.getVelocityXBasicDecimalP().setint(x * this.SCALE_FACTOR2)
        this.velocityInterface.getVelocityYBasicDecimalP().setint(y * this.SCALE_FACTOR2)
    }

    //}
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

    def resetAnimation() : Unit = {
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation)
    }

    def animate(timeDelta : Long) : Unit = {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100)
        this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta)
        this.primitiveDrawing.nextFrame()
    }

    def updateRotation(timeDelta : Long) : Unit = {
        this.dimensionalBehavior.updateRotation(this, timeDelta)
    }

    //    private float lastScaleY = Float.MIN_VALUE;
    def setScalable() : Unit = {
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
        try {
            super.paintFirst(graphics)
            //int y = this.y - quarterHeight;
            val viewPosition : ViewPositionBase = this.getViewPosition()
            val x : Int = viewPosition.getX()
            val y : Int = viewPosition.getY()
            //for (int index = 0; index < SIZE; index++) {
            this.indexedAnimationInterfaceArrayP(this.gdObject.animation).paintXY(graphics, x, y)
            //}
            this.primitiveDrawing.paintXY(graphics, x, y)
            //this.paintPoints(graphics);
            this.paintDebug(graphics)
        } catch {
            case e : Exception => {
                //logUtil.put(new StringMaker().append(this.getName()).append(" GDObject name: ").append(this.gdObject.name).toString(), this, "paint");
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e)
            }
        }
    }

    override def paintThreed(graphics : Graphics) : Unit = {
        try {
            val viewPosition : ViewPositionBase = this.getViewPosition()
            val x : Int = viewPosition.getX()
            val y : Int = viewPosition.getY()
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

}


