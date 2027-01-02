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
package org.allbinary.game.layout

import org.allbinary.graphics.color.BasicColor
import org.allbinary.graphics.color.BasicColorFactory
import org.allbinary.string.CommonLabels
import org.allbinary.string.CommonSeps
import org.allbinary.game.configuration.feature.Feature
import org.allbinary.game.configuration.feature.Features
import org.allbinary.game.layer.behavior.GDBehavior
import org.allbinary.game.layer.behavior.GDBehaviorUtil
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layer.GDWorldImage
import org.allbinary.graphics.GPoint
import javax.microedition.lcdui.Graphics
import org.allbinary.graphics.GraphicsStrings
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.math.NoDecimalTrigTable
import org.allbinary.graphics.opengles.OpenGLFeature
import org.allbinary.graphics.opengles.OpenGLFeatureFactory
import org.allbinary.math.PositionStrings
import org.allbinary.logic.string.StringMaker
import org.allbinary.logic.string.StringUtil

open class GDObject : java.lang.Object {
    companion object {
        @JvmField val NO_SHARED_FRAME: Array<GDWorldImage?> = arrayOfNulls<GDWorldImage>(0)

        private val NO_TURRETS: Array<GDTurret?> = arrayOfNulls<GDTurret>(0)

        private val NO_PARTS: Array<DoubleArray?> = arrayOfNulls<DoubleArray>(0)

        private val NO_ANIMATION_PARTS: Array<Array<DoubleArray?>?> = arrayOfNulls<Array<DoubleArray?>>(0)

    }

    @JvmField val logUtil: LogUtil = LogUtil.getInstance()

    private val noDecimalTrigTable: NoDecimalTrigTable? = NoDecimalTrigTable.getInstance()

    @JvmField var initialVariables: GDInitialVariables = GDInitialVariables.getInstance()

    @get:JvmName("name_get") @set:JvmName("name_set") lateinit var name: String

    @get:JvmName("type_get") @set:JvmName("type_set") lateinit var type: String

    @JvmField val behaviorArray: Array<GDBehavior?> = arrayOfNulls<GDBehavior>(GDBehaviorUtil.getInstance().MAX)

    @JvmField val isBehaviorEnabledArray: BooleanArray = BooleanArray(10)

    @JvmField val hasBehaviorArray: BooleanArray = BooleanArray(10)

    private var offsetBehavior: BaseOffsetBehavior? = null

    @JvmField var xP: Int = 0

    @JvmField var yP: Int = 0

    @JvmField var zOrder: Int = 0

    @JvmField var placementDepthBase: Int = 0

    @JvmField var gdLayerName: String? = ""

    @JvmField var sharedFrame: Array<GDWorldImage?>? = GDObject.NO_SHARED_FRAME

    @JvmField var rotationP: Float = 0.0f

    @JvmField var rotationZP: Float = 0.0f

    @JvmField var angleP: Short = 0

    @JvmField var movement_angle: Int = 0

    @JvmField var scaleX: Float = 1.0f

    @JvmField var scaleY: Float = 1.0f

    @JvmField var initScaleX: Float = 1.0f

    @JvmField var initScaleY: Float = 1.0f

    @JvmField var customScale: Float = 1.0f

    @JvmField var maskAnchorX: Double = 0.0

    @JvmField var maskAnchorY: Double = 0.0

    @JvmField var animation: Int = 0

    @JvmField var video: GDVideoTimeline = GDVideoTimeline.EMPTY

    private var turrets: Array<GDTurret?>? = GDObject.NO_TURRETS

    open fun configureTurret(name: String, minimum: Double, maximum: Double, speedMax: Double, acceleration: Double, deceleration: Double, rotate: Boolean) {
        val configured: Array<GDTurret?> = arrayOfNulls<GDTurret>(this.turrets!!.size + 1)
        System.arraycopy(this.turrets, 0, configured, 0, this.turrets!!.size)
        configured[this.turrets!!.size] = GDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
        this.turrets = configured
    }

    open fun turret(name: String): GDTurret {
        for (turret in this.turrets!!) {
            if (turret!!.name!!.equals(name)) {
                return turret!!
            }
        }
        throw IllegalArgumentException("Unknown turret " + name)
    }

    open fun configureClip(frames: Int, strip: Int, rate: Double, loop: Boolean, volume: Double) {
        this.video = GDVideoTimeline(frames, strip, rate, loop, volume)
    }

    @JvmField var timeScale: Float = 1.0f

    @JvmField var animationMixingDuration: Float = 0.0f

    @JvmField var opacity: Float = 255.0f

    @JvmField var basicColor: BasicColor? = BasicColorFactory.getInstance().NULL_COLOR

    @JvmField var widthAtInitialScale: Int = 0

    @JvmField var heightAtInitialScale: Int = 0

    @JvmField var width: Int = 0

    @JvmField var height: Int = 0

    private var halfWidth: Int = 0

    private var halfHeight: Int = 0

    @JvmField var updateSinceSetAngle: Boolean = false

    @JvmField var forceAngle: Int = 0

    constructor(width: Int, height: Int, name: String, type: String) : super() {
        this.name = name
        this.type = type
        this.updateSize(width, height)
        val features: Features = Features.getInstance()
        val openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            this.offsetBehavior = BaseOffsetBehavior.getInstance()
        } else {
            this.offsetBehavior = OffsetBehavior.getInstance()
        }
    }

    open fun set(unknown: String, x: Double, y: Double, zOrder: Int) {
        this.set(unknown, x.toInt(), y.toInt(), zOrder)
    }

    open fun set(unknown: String, x: Int, y: Int, zOrder: Int) {
        this.xP = x
        this.yP = y
        this.remainderX = 0.0
        this.remainderY = 0.0
        this.zOrder = zOrder
        this.placementDepthBase = 0
    }

    open fun updateScale(scaleX: Float, scaleY: Float) {
        this.initScaleX = scaleX
        this.initScaleY = scaleY
        this.updateSize((this.width.toFloat() * scaleX).toInt(), (this.height.toFloat() * scaleY).toInt())
    }

    open fun updateSize(width: Int, height: Int) {
        this.width = width
        this.height = height
        this.halfWidth = width / 2
        this.halfHeight = height / 2
    }

    open fun hasEffect(name: String?): Boolean {
        return false
    }

    open fun usesMultipleDirections(): Boolean {
        return false
    }

    open fun Direction(): Int {
        return this.directionOrAngle()
    }

    open fun Animation(): Int {
        return this.animation
    }

    open fun directionOrAngle(): Int {
        val angle: Int = this.Angle().toInt()
        if (this.usesMultipleDirections()) {
            val normalized: Int = (angle % 360 + 360) % 360
            return (normalized + 22) / 45 % 8
        }
        return angle
    }

    open fun ForceAngle(): Int {
        return this.forceAngle
    }

    open fun animationFrameCount(): Int {
        return 0
    }

    open fun setAnimationByIndex(index: Int): Boolean {
        return this.setAnimation(this.getAnimationFromIndex(index))
    }

    open fun getAnimationFromIndex(index: Int): String {
        return StringUtil.getInstance().EMPTY_STRING
    }

    open fun getAnimation(animationName: String): String {
        throw RuntimeException()
    }

    open fun setAnimation(animationName: String): Boolean {
        return false
    }

    open fun Width(graphicsCanBeNull: Graphics?): Int {
        return this.width
    }

    open fun Height(graphicsCanBeNull: Graphics?): Int {
        return this.height
    }

    private var remainderX: Double = 0.0

    open fun addX(change: Double) {
        this.remainderX += change
        val delta: Int = Math.round(this.remainderX).toInt()
        this.remainderX -= delta.toDouble()
        this.xP += delta
    }

    open fun setX(x: Double) {
        this.setX(x.toInt())
    }

    open fun setX(x: Int) {
        this.xP = x
    }

    private var remainderY: Double = 0.0

    open fun addY(change: Double) {
        this.remainderY += change
        val delta: Int = Math.round(this.remainderY).toInt()
        this.remainderY -= delta.toDouble()
        this.yP += delta
    }

    open fun setY(y: Double) {
        this.setY(y.toInt())
    }

    open fun setY(y: Int) {
        this.yP = y
    }

    open fun X(): Int {
        return this.xP
    }

    open fun Y(): Int {
        return this.yP
    }

    open fun AngleToObject(other: GDObject): Int {
        return this.AngleToPosition(other.CenterX(), other.CenterY())
    }

    open fun AngleToPosition(x: Int, y: Int): Int {
        return Math.round(Math.toDegrees(Math.atan2((y - this.CenterY()).toDouble(), (x - this.CenterX()).toDouble()))).toInt()
    }

    open fun BoundingBoxLeft(): Int {
        return this.X()
    }

    open fun BoundingBoxBottom(): Int {
        return this.Y2()
    }

    open fun BoundingBoxTop(): Int {
        return this.Y()
    }

    open fun XFromAngleAndDistance(degrees: Double, distance: Double): Double {
        return this.CenterX().toDouble() + distance * Math.cos(Math.toRadians(degrees))
    }

    open fun YFromAngleAndDistance(degrees: Double, distance: Double): Double {
        return this.CenterY().toDouble() + distance * Math.sin(Math.toRadians(degrees))
    }

    open fun BoundingBoxCenterX(): Int {
        return this.CenterX()
    }

    open fun BoundingBoxCenterY(): Int {
        return this.CenterY()
    }

    open fun BoundingBoxRight(): Int {
        return this.X2()
    }

    open fun ScaleX(): Float {
        return this.scaleX
    }

    open fun ScaleY(): Float {
        return this.scaleY
    }

    @JvmField var centeredParts: Array<DoubleArray?> = GDObject.NO_PARTS

    @JvmField var animationParts: Array<Array<DoubleArray?>?> = GDObject.NO_ANIMATION_PARTS

    @JvmField var orbitSurface: Boolean = false

    @JvmField var boxOriginX: Double = 0.0

    @JvmField var boxOriginY: Double = 0.0

    open fun collisionParts(): Array<DoubleArray?> {
        return if (this.animation >= 0 && this.animation < this.animationParts.size) this.animationParts[this.animation]!! else this.centeredParts
    }

    open fun intersectsCenteredParts(box: GDObject): Boolean {
        if (this.scaleX == 0.0f || this.scaleY == 0.0f) {
            return false
        }
        val cx: Double = (box.X().toDouble() + box.width.toDouble() * 0.5 - box.boxOriginX * Math.abs(box.scaleX).toDouble() - this.X().toDouble()) / this.scaleX.toDouble()
        val cy: Double = (box.Y().toDouble() + box.height.toDouble() * 0.5 - box.boxOriginY * Math.abs(box.scaleY).toDouble() - this.Y().toDouble()) / this.scaleY.toDouble()
        val halfWidth: Double = Math.abs(box.width.toDouble() * 0.5 / this.scaleX.toDouble())
        val halfHeight: Double = Math.abs(box.height.toDouble() * 0.5 / this.scaleY.toDouble())
        for (vertices in this.collisionParts()) {
            var separated: Boolean = false
            var edge: Int = -4
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    edge += 2
                }
                if (!(edge < vertices!!.size)) {
                    break
                }
                val next: Int = if (edge + 2 == vertices!!.size) 0 else edge + 2
                val nx: Double = if (edge < 0) (if (edge == -4) 1 else 0).toDouble() else vertices!![next + 1] - vertices!![edge + 1]
                val ny: Double = if (edge < 0) (if (edge == -2) 1 else 0).toDouble() else vertices!![edge] - vertices!![next]
                if (nx == 0.0 && ny == 0.0) {
                    continue
                }
                val radius: Double = halfWidth * Math.abs(nx) + halfHeight * Math.abs(ny)
                var min: Double = java.lang.Double.POSITIVE_INFINITY
                var max: Double = java.lang.Double.NEGATIVE_INFINITY
                var point: Int = 0
                while (point < vertices!!.size) {
                    val distance: Double = (vertices!![point] - cx) * nx + (vertices!![point + 1] - cy) * ny
                    min = Math.min(min, distance)
                    max = Math.max(max, distance)
                    point += 2
                }
                if (min > radius || max < -radius) {
                    separated = true
                    break
                }
            }
            if (!separated) {
                return true
            }
        }
        return false
    }

    private var centerAtOrigin: Boolean = false

    open fun rotateAboutOrigin(originX: Double, originY: Double) {
        this.centerAtOrigin = true
        val radians: Double = Math.toRadians(this.Angle().toDouble())
        val cosine: Double = Math.cos(radians)
        val sine: Double = Math.sin(radians)
        val x: Double = this.width.toDouble() * 0.5 - originX
        val y: Double = this.height.toDouble() * 0.5 - originY
        this.boxOriginX = this.width.toDouble() * 0.5 - (x * cosine - y * sine)
        this.boxOriginY = this.height.toDouble() * 0.5 - (x * sine + y * cosine)
    }

    open fun CenterX(): Int {
        return if (this.centerAtOrigin) this.X() else this.X() + this.width / 2 - (this.width.toDouble() * this.maskAnchorX).toInt()
    }

    open fun CenterY(): Int {
        return if (this.centerAtOrigin) this.Y() else this.Y() + this.height / 2 - (this.height.toDouble() * this.maskAnchorY).toInt()
    }

    open fun X2(): Int {
        return this.xP + this.width
    }

    open fun Y2(): Int {
        return this.yP + this.height
    }

    private val offsetX: Float = GDConfig.getInstance().getInverseScale()

    private val offsetY: Float = 1.0f

    open fun PointX(point: GPoint): Int {
        var adjustedAngle: Int = this.angleP.toInt()
        while (adjustedAngle > 359) {
            adjustedAngle -= 360
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360
        }
        val x: Int = (this.noDecimalTrigTable!!.cos(adjustedAngle) * (point.getX() - this.halfWidth - this.halfWidth / 2).toLong()).toInt() / this.noDecimalTrigTable!!.SCALE
        return (this.xP.toFloat() + x.toFloat() * this.offsetX + this.offsetBehavior!!.PointX(this.halfWidth).toFloat()).toInt()
    }

    open fun PointY(point: GPoint): Int {
        var adjustedAngle: Int = this.angleP.toInt()
        while (adjustedAngle > 359) {
            adjustedAngle -= 360
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360
        }
        if (point.getX() > this.halfWidth) {
            val y: Int = (this.noDecimalTrigTable!!.sin(adjustedAngle) * (point.getY() - this.halfHeight / 2).toLong()).toInt() / this.noDecimalTrigTable!!.SCALE
            return (this.yP.toFloat() + y.toFloat() * this.offsetY + this.offsetBehavior!!.PointY(this.halfHeight).toFloat()).toInt()
        } else {
            val y_1: Int = (this.noDecimalTrigTable!!.sin(adjustedAngle) * (-(point.getY() - this.halfHeight / 2)).toLong()).toInt() / this.noDecimalTrigTable!!.SCALE
            return (this.yP.toFloat() + y_1.toFloat() * this.offsetY + this.offsetBehavior!!.PointY(this.halfHeight).toFloat()).toInt()
        }
        throw IllegalStateException()
    }

    open fun setAngle(angle: Short) {
        this.angleP = angle
    }

    open fun setAngle(angle: Short, gameLayer: GDGameLayer?) {
        this.updateSinceSetAngle = false
        var adjustedAngle: Short = angle
        while (adjustedAngle.toInt() > 359) {
            adjustedAngle = (adjustedAngle.toInt() - 360).toShort()
        }
        while (adjustedAngle.toInt() < 0) {
            adjustedAngle = (adjustedAngle.toInt() + 360).toShort()
        }
        val change: Short = (adjustedAngle.toInt() - this.angleP.toInt()).toShort()
        this.angleP = adjustedAngle
        gameLayer!!.setRotation(change)
    }

    open fun Angle(gameLayer: GDGameLayer): Short {
        return this.angleP
    }

    open fun Angle(): Short {
        return this.angleP
    }

    open fun Variable(value: Int): Int {
        return value
    }

    open fun Variable(value: Float): Float {
        return value
    }

    open fun VariableChildCount(array: IntArray): Int {
        return array.size
    }

    open fun VariableChildCount(array: Array<String?>): Int {
        return array.size
    }

    open fun ObjectName(): String {
        return this.name
    }

    open fun reset() {
    }

    open fun getBehavior(index: Int): GDBehavior {
        return (this.behaviorArray[index] as GDBehavior?)!!
    }

    open fun toShortString(): String {
        val commonSeps: CommonSeps = CommonSeps.getInstance()
        val gdObjectStrings: GDObjectStrings = GDObjectStrings.getInstance()
        val positionStrings: PositionStrings = PositionStrings.getInstance()
        val commonLabels: CommonLabels = CommonLabels.getInstance()
        val stringBuilder: StringMaker = StringMaker()
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonLabels.HEIGHT_LABEL).appendint(this.height).toString()
    }

    public override fun toString(): String {
        val commonSeps: CommonSeps = CommonSeps.getInstance()
        val graphicsStrings: GraphicsStrings = GraphicsStrings.getInstance()
        val positionStrings: PositionStrings = PositionStrings.getInstance()
        val commonLabels: CommonLabels = CommonLabels.getInstance()
        val gdObjectStrings: GDObjectStrings = GDObjectStrings.getInstance()
        val stringBuilder: StringMaker = StringMaker()
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).appendint(this.hashCode()).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(this.zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.height).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.halfWidth).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.halfHeight).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(this.animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(this.angleP.toInt()).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(this.movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(this.rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(this.opacity).toString()
    }

}


