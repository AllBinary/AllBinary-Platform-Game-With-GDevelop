/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.AndroidUtil
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.layer.GDGameLayer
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

    var rotationP : Float = scala.compiletime.uninitialized

    var rotationZP : Float = scala.compiletime.uninitialized

    var angleP : Short = scala.compiletime.uninitialized

    var movement_angle : Int = scala.compiletime.uninitialized

    var scaleX : Float = 1.0f

    var scaleY : Float = 1.0f

    var initScaleX : Float = 1.0f

    var initScaleY : Float = 1.0f

    var customScale : Float = 1.0f

    var animation : Int = scala.compiletime.uninitialized

    var timeScale : Float = 1.0f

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

    def set(unknown : String, x : Int, y : Int, zOrder : Int) : Unit = {
        this.xP = x
        this.yP = y
        this.zOrder = zOrder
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

    def ForceAngle() : Int = {
        return this.forceAngle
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

    def setX(x : Double) : Unit = {
        this.setX(x.toInt)
    }

    //private static final String MAP = "Map";
    def setX(x : Int) : Unit = {
        //        } else {
        this.xP = x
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
        //this.setAngle(adjustedAngle);
        this.angleP = adjustedAngle
        //        if (gameLayer != CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER) {
        gameLayer.setRotation(adjustedAngle)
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
}


