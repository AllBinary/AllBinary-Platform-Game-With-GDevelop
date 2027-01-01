/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.AndroidUtil
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.GDWorldImage
import _root_.org.allbinary.game.layer.behavior.GDBehavior
import _root_.org.allbinary.game.layer.behavior.GDBehaviorUtil
import _root_.org.allbinary.graphics.GPoint
import _root_.org.allbinary.graphics.GraphicsStrings
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.graphics.opengles.OpenGLFeatureFactory
import _root_.org.allbinary.string.CommonSeps
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.math.NoDecimalTrigTable
import _root_.org.allbinary.math.PositionStrings
import _root_.org.allbinary.string.CommonLabels

/**  *  * @author User  */
class GDObject(param_width : Int, param_height : Int, param_name : String, param_type : String) {
    import _root_.org.allbinary.game.layout.GDObject.{NO_SHARED_FRAME as _, *}
    def NO_SHARED_FRAME : Array[GDWorldImage] = _root_.org.allbinary.game.layout.GDObject.NO_SHARED_FRAME

    val logUtil : LogUtil = LogUtil.getInstance()

    private val noDecimalTrigTable : NoDecimalTrigTable = NoDecimalTrigTable.getInstance()

    var initialVariables : GDInitialVariables = GDInitialVariables.getInstance()

    //public boolean debug = false;
    var name : String = scala.compiletime.uninitialized

    var `type` : String = scala.compiletime.uninitialized

    val behaviorArray : Array[GDBehavior] = new Array[GDBehavior](GDBehaviorUtil.getInstance().MAX)

    //BEHAVIOR_MAX
    val isBehaviorEnabledArray : Array[Boolean] = new Array[Boolean](10)

    //BEHAVIOR_MAX
    val hasBehaviorArray : Array[Boolean] = new Array[Boolean](10)

    private var offsetBehavior : BaseOffsetBehavior = scala.compiletime.uninitialized

    var xP : Int = scala.compiletime.uninitialized

    var yP : Int = scala.compiletime.uninitialized

    var zOrder : Int = scala.compiletime.uninitialized

    var placementDepthBase : Int = scala.compiletime.uninitialized

    var gdLayerName : String = ""

    var sharedFrame : Array[GDWorldImage] = GDObject.NO_SHARED_FRAME

    var rotationP : Float = scala.compiletime.uninitialized

    var rotationZP : Float = scala.compiletime.uninitialized

    var angleP : Short = scala.compiletime.uninitialized

    var movement_angle : Int = scala.compiletime.uninitialized

    var scaleX : Float = 1.0f

    var scaleY : Float = 1.0f

    var initScaleX : Float = 1.0f

    var initScaleY : Float = 1.0f

    var customScale : Float = 1.0f

    var maskAnchorX : Double = scala.compiletime.uninitialized

    var maskAnchorY : Double = scala.compiletime.uninitialized

    var animation : Int = scala.compiletime.uninitialized

    var video : GDVideoTimeline = GDVideoTimeline.EMPTY

    private var turrets : Array[GDTurret] = GDObject.NO_TURRETS

    var timeScale : Float = 1.0f

    var animationMixingDuration : Float = scala.compiletime.uninitialized

    var opacity : Float = 255

    var basicColor : BasicColor = BasicColorFactory.getInstance().NULL_COLOR

    //    public int canvasHeight;
    var widthAtInitialScale : Int = scala.compiletime.uninitialized

    var heightAtInitialScale : Int = scala.compiletime.uninitialized

    var width : Int = scala.compiletime.uninitialized

    var height : Int = scala.compiletime.uninitialized

    private var halfWidth : Int = scala.compiletime.uninitialized

    private var halfHeight : Int = scala.compiletime.uninitialized

    var updateSinceSetAngle : Boolean = scala.compiletime.uninitialized

    var forceAngle : Int = 0

    private var remainderX : Double = scala.compiletime.uninitialized

    private var remainderY : Double = scala.compiletime.uninitialized

    var centeredParts : Array[Array[Double]] = GDObject.NO_PARTS

    var animationParts : Array[Array[Array[Double]]] = GDObject.NO_ANIMATION_PARTS

    var orbitSurface : Boolean = scala.compiletime.uninitialized

    var boxOriginX : Double = scala.compiletime.uninitialized

    var boxOriginY : Double = scala.compiletime.uninitialized

    private var centerAtOrigin : Boolean = scala.compiletime.uninitialized

    private val offsetX : Float = GDConfig.getInstance().getInverseScale()

    private val offsetY : Float = 1.00f

    //Constructor
    {
        val width : Int = param_width
        val height : Int = param_height
        val name : String = param_name
        val `type` : String = param_type
        this.name = name
        this.`type` = `type`
        this.updateSize(width, height)
        val features : Features = Features.getInstance()
        val openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            this.offsetBehavior = BaseOffsetBehavior.getInstance()
        } else {
            this.offsetBehavior = OffsetBehavior.getInstance()
        }
    }

    def configureTurret(name : String, minimum : Double, maximum : Double, speedMax : Double, acceleration : Double, deceleration : Double, rotate : Boolean) : Unit = {
        val configured : Array[GDTurret] = new Array[GDTurret](this.turrets.length + 1)
        System.arraycopy(this.turrets, 0, configured, 0, this.turrets.length)
        configured(this.turrets.length) = new GDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
        this.turrets = configured
    }

    def turret(name : String) : GDTurret = {

        {
            val array_N84683 = this.turrets
            var index_N84683 : Int = 0
            while (index_N84683 < array_N84683.length) {
                val turret : GDTurret = array_N84683(index_N84683)
                index_N84683 += 1
                if (turret.name.equals(name)) {
                    return turret
                }
            }
        }
        throw new IllegalArgumentException("Unknown turret " + name)
    }

    def configureClip(frames : Int, strip : Int, rate : Double, loop : Boolean, volume : Double) : Unit = {
        this.video = new GDVideoTimeline(frames, strip, rate, loop, volume)
    }

    def set(unknown : String, x : Double, y : Double, zOrder : Int) : Unit = {
        this.set(unknown, x.toInt, y.toInt, zOrder)
    }

    def set(unknown : String, x : Int, y : Int, zOrder : Int) : Unit = {
        this.xP = x
        this.yP = y
        this.remainderX = 0
        this.remainderY = 0
        this.zOrder = zOrder
        this.placementDepthBase = 0
    }

    def updateScale(scaleX : Float, scaleY : Float) : Unit = {
        this.initScaleX = scaleX
        this.initScaleY = scaleY
        this.updateSize((this.width * scaleX).toInt, (this.height * scaleY).toInt)
    }

    def updateSize(width : Int, height : Int) : Unit = {
        this.width = width
        this.height = height
        this.halfWidth = width / 2
        this.halfHeight = height / 2
    }

    def hasEffect(name : String) : Boolean = {
        return false
    }

    def usesMultipleDirections() : Boolean = {
        return false
    }

    def Direction() : Int = {
        return this.directionOrAngle()
    }

    def Animation() : Int = {
        return this.animation
    }

    def directionOrAngle() : Int = {
        val angle : Int = this.Angle()
        if (this.usesMultipleDirections()) {
            val normalized : Int = ((angle % 360) + 360) % 360
            return ((normalized + 22) / 45) % 8
        }
        return angle
    }

    def ForceAngle() : Int = {
        return this.forceAngle
    }

    def animationFrameCount() : Int = {
        return 0
    }

    def setAnimationByIndex(index : Int) : Boolean = {
        return this.setAnimation(this.getAnimationFromIndex(index))
    }

    def getAnimationFromIndex(index : Int) : String = {
        return StringUtil.getInstance().EMPTY_STRING
    }

    def getAnimation(animationName : String) : String = {
        throw new RuntimeException()
    }

    def setAnimation(animationName : String) : Boolean = {
        return false
    }

    def Width(graphicsCanBeNull : Graphics) : Int = {
        //return canvasWidth;
        return this.width
    }

    def Height(graphicsCanBeNull : Graphics) : Int = {
        //return canvasHeight;
        return this.height
    }

    def addX(change : Double) : Unit = {
        this.remainderX += change
        val delta : Int = Math.round(this.remainderX).toInt
        this.remainderX -= delta
        this.xP += delta
    }

    def setX(x : Double) : Unit = {
        this.setX(x.toInt)
    }

    //private static final String MAP = "Map";
    def setX(x : Int) : Unit = {
        //        } else {
        this.xP = x
    }

    def addY(change : Double) : Unit = {
        this.remainderY += change
        val delta : Int = Math.round(this.remainderY).toInt
        this.remainderY -= delta
        this.yP += delta
    }

    def setY(y : Double) : Unit = {
        this.setY(y.toInt)
    }

    def setY(y : Int) : Unit = {
        //        } else {
        this.yP = y
    }

    def X() : Int = {
        return this.xP
    }

    def Y() : Int = {
        return this.yP
    }

    def AngleToObject(other : GDObject) : Int = {
        return this.AngleToPosition(other.CenterX(), other.CenterY())
    }

    def AngleToPosition(x : Int, y : Int) : Int = {
        return Math.round(Math.toDegrees(Math.atan2(y - this.CenterY(), x - this.CenterX()))).toInt
    }

    def BoundingBoxLeft() : Int = {
        return this.X()
    }

    def BoundingBoxBottom() : Int = {
        return this.Y2()
    }

    def BoundingBoxTop() : Int = {
        return this.Y()
    }

    def XFromAngleAndDistance(degrees : Double, distance : Double) : Double = {
        return this.CenterX() + (distance * Math.cos(Math.toRadians(degrees)))
    }

    def YFromAngleAndDistance(degrees : Double, distance : Double) : Double = {
        return this.CenterY() + (distance * Math.sin(Math.toRadians(degrees)))
    }

    def BoundingBoxCenterX() : Int = {
        return this.CenterX()
    }

    def BoundingBoxCenterY() : Int = {
        return this.CenterY()
    }

    def BoundingBoxRight() : Int = {
        return this.X2()
    }

    def ScaleX() : Float = {
        return this.scaleX
    }

    def ScaleY() : Float = {
        return this.scaleY
    }

    def collisionParts() : Array[Array[Double]] = {
        return (if ((this.animation >= 0) && (this.animation < this.animationParts.length)) this.animationParts(this.animation) else this.centeredParts)
    }

    // Test each convex part against the box axes and every edge normal in unscaled sprite space.
    def intersectsCenteredParts(box : GDObject) : Boolean = {
        if ((this.scaleX == 0) || (this.scaleY == 0)) {
            return false
        }
        val cx : Double = (((box.X() + (box.width * 0.5)) - (box.boxOriginX * Math.abs(box.scaleX))) - this.X()) / this.scaleX
        val cy : Double = (((box.Y() + (box.height * 0.5)) - (box.boxOriginY * Math.abs(box.scaleY))) - this.Y()) / this.scaleY
        val halfWidth : Double = Math.abs((box.width * 0.5) / this.scaleX)
        val halfHeight : Double = Math.abs((box.height * 0.5) / this.scaleY)

        {
            val array_N90525 = this.collisionParts()
            var index_N90525 : Int = 0
            while (index_N90525 < array_N90525.length) {
                val vertices : Array[Double] = array_N90525(index_N90525)
                index_N90525 += 1
                var separated : Boolean = false

                {
                    var edge : Int = -4
                    scala.util.boundary { (break_N90560 : scala.util.boundary.Label[Unit]) ?=>
                        while (edge < vertices.length) {
                            scala.util.boundary { (continue_N90560 : scala.util.boundary.Label[Unit]) ?=>
                                val next : Int = (if ((edge + 2) == vertices.length) 0 else edge + 2)
                                val nx : Double = (if (edge < 0) ((if (edge == -4) 1 else 0)) else vertices(next + 1) - vertices(edge + 1))
                                val ny : Double = (if (edge < 0) ((if (edge == -2) 1 else 0)) else vertices(edge) - vertices(next))
                                if ((nx == 0) && (ny == 0)) {
                                    scala.util.boundary.break()(using continue_N90560)
                                }
                                val radius : Double = (halfWidth * Math.abs(nx)) + (halfHeight * Math.abs(ny))
                                var min : Double = _root_.java.lang.Double.POSITIVE_INFINITY
                                var max : Double = _root_.java.lang.Double.NEGATIVE_INFINITY

                                {
                                    var point : Int = 0
                                    while (point < vertices.length) {
                                        val distance : Double = ((vertices(point) - cx) * nx) + ((vertices(point + 1) - cy) * ny)
                                        min = Math.min(min, distance)
                                        max = Math.max(max, distance)
                                        point += 2
                                    }
                                }
                                if ((min > radius) || (max < -radius)) {
                                    separated = true
                                    scala.util.boundary.break()(using break_N90560)
                                }
                            }
                            edge += 2
                        }
                    }
                }
                if (!separated) {
                    return true
                }
            }
        }
        return false
    }

    // turns. GDWorldImage rotates about the middle, so offset its destination.
    def rotateAboutOrigin(originX : Double, originY : Double) : Unit = {
        this.centerAtOrigin = true
        val radians : Double = Math.toRadians(this.Angle())
        val cosine : Double = Math.cos(radians)
        val sine : Double = Math.sin(radians)
        val x : Double = (this.width * 0.5) - originX
        val y : Double = (this.height * 0.5) - originY
        this.boxOriginX = (this.width * 0.5) - ((x * cosine) - (y * sine))
        this.boxOriginY = (this.height * 0.5) - ((x * sine) + (y * cosine))
    }

    def CenterX() : Int = {
        return (if (this.centerAtOrigin) this.X() else (this.X() + (this.width / 2)) - (this.width * this.maskAnchorX).toInt)
    }

    def CenterY() : Int = {
        return (if (this.centerAtOrigin) this.Y() else (this.Y() + (this.height / 2)) - (this.height * this.maskAnchorY).toInt)
    }

    def X2() : Int = {
        return this.xP + this.width
    }

    def Y2() : Int = {
        return this.yP + this.height
    }

    //private final StringMaker stringBuilder = new StringMaker();
    def PointX(point : GPoint) : Int = {
        var adjustedAngle : Int = this.angleP

        {
            while (adjustedAngle > 359) {
                adjustedAngle -= 360
            }
        }

        {
            while (adjustedAngle < 0) {
                adjustedAngle += 360
            }
        }
        val x : Int = (this.noDecimalTrigTable.cos(adjustedAngle) * ((point.getX() - this.halfWidth) - (this.halfWidth / 2))).toInt / this.noDecimalTrigTable.SCALE
        // + this.width
        return ((this.xP + (x * this.offsetX)) + this.offsetBehavior.PointX(this.halfWidth)).toInt
    }

    def PointY(point : GPoint) : Int = {
        var adjustedAngle : Int = this.angleP

        {
            while (adjustedAngle > 359) {
                adjustedAngle -= 360
            }
        }

        {
            while (adjustedAngle < 0) {
                adjustedAngle += 360
            }
        }
        if (point.getX() > this.halfWidth) {
            val y : Int = (this.noDecimalTrigTable.sin(adjustedAngle) * (point.getY() - (this.halfHeight / 2))).toInt / this.noDecimalTrigTable.SCALE
            return ((this.yP + (y * this.offsetY)) + this.offsetBehavior.PointY(this.halfHeight)).toInt
        } else {
            val y : Int = (this.noDecimalTrigTable.sin(adjustedAngle) * -(point.getY() - (this.halfHeight / 2))).toInt / this.noDecimalTrigTable.SCALE
            return ((this.yP + (y * this.offsetY)) + this.offsetBehavior.PointY(this.halfHeight)).toInt
        }
        throw new IllegalStateException()
    }

    def setAngle(angle : Short) : Unit = {
        //        }
        this.angleP = angle
    }

    def setAngle(angle : Short, gameLayer : GDGameLayer) : Unit = {
        this.updateSinceSetAngle = false
        //int adjustedAngle = angle - 270;
        var adjustedAngle : Short = angle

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
        // The animation advances by a relative rotation, even when the event sets an absolute heading.
        val change : Short = (adjustedAngle - this.angleP).toShort
        this.angleP = adjustedAngle
        //        if (gameLayer != CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER) {
        gameLayer.setRotation(change)
    }

    def Angle(gameLayer : GDGameLayer) : Short = {
        return this.angleP
    }

    def Angle() : Short = {
        //.append(objectStrings.ANGLE).append(angle).toString(), this, objectStrings.ANGLE);
        return this.angleP
    }

    def Variable(value : Int) : Int = {
        return value
    }

    def Variable(value : Float) : Float = {
        return value
    }

    def VariableChildCount(array : Array[Int]) : Int = {
        return array.length
    }

    def VariableChildCount(array : Array[String]) : Int = {
        return array.length
    }

    def ObjectName() : String = {
        return this.name
    }

    def reset() : Unit = {
    }

    def getBehavior(index : Int) : GDBehavior = {
        return this.behaviorArray(index).asInstanceOf[GDBehavior]
    }

    def toShortString() : String = {
        val commonSeps : CommonSeps = CommonSeps.getInstance()
        val gdObjectStrings : GDObjectStrings = GDObjectStrings.getInstance()
        val positionStrings : PositionStrings = PositionStrings.getInstance()
        val commonLabels : CommonLabels = CommonLabels.getInstance()
        val stringBuilder : StringMaker = new StringMaker()
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonLabels.HEIGHT_LABEL).appendint(this.height).toString()
    }

    override def toString() : String = {
        val commonSeps : CommonSeps = CommonSeps.getInstance()
        val graphicsStrings : GraphicsStrings = GraphicsStrings.getInstance()
        val positionStrings : PositionStrings = PositionStrings.getInstance()
        val commonLabels : CommonLabels = CommonLabels.getInstance()
        val gdObjectStrings : GDObjectStrings = GDObjectStrings.getInstance()
        val stringBuilder : StringMaker = new StringMaker()
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).appendint(this.hashCode()).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(this.zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.height).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.halfWidth).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.halfHeight).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(this.animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(this.angleP).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(this.movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(this.rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(this.opacity).toString()
    }

}

object GDObject {
    val NO_SHARED_FRAME : Array[GDWorldImage] = new Array[GDWorldImage](0)

    private val NO_TURRETS : Array[GDTurret] = new Array[GDTurret](0)

    private val NO_PARTS : Array[Array[Double]] = new Array[Array[Double]](0)

    private val NO_ANIMATION_PARTS : Array[Array[Array[Double]]] = new Array[Array[Array[Double]]](0)

}


