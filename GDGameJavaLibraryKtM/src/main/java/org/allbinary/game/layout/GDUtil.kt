/*
 * AllBinary Open License Version 1
 * Copyright (c) 2026 AllBinary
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
import org.allbinary.string.CommonSeps
import java.util.Date
import org.allbinary.game.canvas.GDSceneGlobals
import org.allbinary.game.configuration.persistance.GDStructure
import org.allbinary.graphics.GPoint
import org.allbinary.canvas.GameGlobalsFactory
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import org.allbinary.time.GameTickTimeDelayHelper
import org.allbinary.game.rand.MyRandomFactory
import org.allbinary.logic.math.SmallIntegerSingletonFactory
import org.allbinary.logic.string.StringMaker
import org.allbinary.time.TimeDelayHelper

open class GDUtil : java.lang.Object {
    companion object {
        private val instance: GDUtil = GDUtil()

        fun getInstance(): GDUtil? {
            return GDUtil.instance
        }

    }

    constructor() : super()

    private val commonSeps: CommonSeps? = CommonSeps.getInstance()

    private val smallIntegerSingletonFactory: SmallIntegerSingletonFactory? = SmallIntegerSingletonFactory.getInstance()

    private val randomFactory: MyRandomFactory? = MyRandomFactory.getInstance()

    private val gameGlobalsFactory: GameGlobalsFactory? = GameGlobalsFactory.getInstance()

    private val gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton? = GameTickDisplayInfoSingleton.getInstance()

    @JvmField val globalsGameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelper(System.currentTimeMillis())

    open fun TimeDelta(): Double {
        return this.globalsGameTickTimeDelayHelper.timeDelta.toDouble() * 0.001
    }

    private var adaptResolution: Boolean = false

    private var resizeMode: String? = ""

    open fun setAdaptResolution(enabled: Boolean, projectWidth: Int, projectHeight: Int) {
        if (enabled && this.resolutionWidth == 0) {
            this.setResolution(projectWidth, projectHeight)
        }
        this.adaptResolution = enabled
    }

    open fun setResizeMode(mode: String?) {
        this.resizeMode = mode
    }

    open fun mouseInsideCanvas(): Boolean {
        val x: Int = this.MouseX()
        val y: Int = this.MouseY()
        return x >= 0 && y >= 0 && x < this.ScreenWidth() && y < this.gameTickDisplayInfoSingleton!!.getLastHeight()
    }

    private var resolutionWidth: Int = 0

    private var resolutionHeight: Int = 0

    open fun setResolution(width: Int, height: Int) {
        if (width > 0 && height > 0) {
            this.resolutionWidth = width
            this.resolutionHeight = height
        }
    }

    open fun resetResolution() {
        this.adaptResolution = false
        this.resizeMode = ""
        this.resolutionWidth = 0
        this.resolutionHeight = 0
    }

    open fun ScreenWidth(): Int {
        return this.gameTickDisplayInfoSingleton!!.getLastWidth()
    }

    private var currentSceneName: String? = ""

    open fun setCurrentSceneName(name: String?) {
        this.currentSceneName = name
    }

    open fun CurrentSceneName(): String? {
        return this.currentSceneName
    }

    open fun SceneWindowWidth(): Int {
        val physical: Int = this.gameTickDisplayInfoSingleton!!.getLastWidth()
        val other: Int = this.gameTickDisplayInfoSingleton!!.getLastHeight()
        if (this.adaptResolution && this.resolutionHeight > 0 && physical > 0 && other > 0 && ("adaptWidth".equals(this.resizeMode) || "scaleOuter".equals(this.resizeMode) && physical.toLong() * this.resolutionHeight.toLong() > other.toLong() * this.resolutionWidth.toLong())) {
            return (this.resolutionHeight.toLong() * physical.toLong() / other.toLong()).toInt()
        }
        return if (this.resolutionWidth > 0) this.resolutionWidth else physical
    }

    open fun getWindowHeightScale(designHeight: Int): Float {
        val height: Int = this.gameTickDisplayInfoSingleton!!.getLastHeight()
        return if (height > 0) height.toFloat() / designHeight.toFloat() else 1.0f
    }

    open fun SceneWindowHeight(): Int {
        val physical: Int = this.gameTickDisplayInfoSingleton!!.getLastHeight()
        val other: Int = this.gameTickDisplayInfoSingleton!!.getLastWidth()
        if (this.adaptResolution && this.resolutionWidth > 0 && physical > 0 && other > 0 && ("adaptHeight".equals(this.resizeMode) || "scaleOuter".equals(this.resizeMode) && physical.toLong() * this.resolutionWidth.toLong() > other.toLong() * this.resolutionHeight.toLong())) {
            return (this.resolutionWidth.toLong() * physical.toLong() / other.toLong()).toInt()
        }
        return if (this.resolutionHeight > 0) this.resolutionHeight else physical
    }

    open fun createTint(argb: Int): BasicColor? {
        return BasicColorFactory.getInstance().createInstanceA(argb and -16777216, argb and 16777215)
    }

    open fun RandomInRange(a: Int, b: Int): Int {
        return Math.min(a, b) + this.Random(Math.abs(b - a))
    }

    open fun CameraBorderLeft(): Int {
        return this.CameraX("", 0) - this.SceneWindowWidth() / 2
    }

    open fun CameraBorderLeft(layer: String?): Int {
        return this.CameraBorderLeft(layer, 0)
    }

    open fun CameraBorderTop(layer: String?): Int {
        return this.CameraBorderTop(layer, 0)
    }

    open fun CameraBorderBottom(layer: String?): Int {
        return this.CameraBorderBottom(layer, 0)
    }

    open fun CameraZoom(layer: String?, camera: Int): Double {
        return if (GDSceneGlobals.hasCurrent()) GDSceneGlobals.current()!!.instructions.cameraZoom(layer) else 1.0
    }

    open fun CameraBorderLeft(layer: String?, camera: Int): Int {
        return this.CameraX(layer, camera) - this.SceneWindowWidth() / 2
    }

    open fun CameraBorderTop(layer: String?, camera: Int): Int {
        return this.CameraY(layer, camera) - this.SceneWindowHeight() / 2
    }

    open fun CameraBorderRight(layer: String?, camera: Int): Int {
        return this.CameraBorderLeft(layer, camera) + this.SceneWindowWidth()
    }

    open fun CameraBorderBottom(layer: String?, camera: Int): Int {
        return this.CameraBorderTop(layer, camera) + this.SceneWindowHeight()
    }

    open fun CameraBorderTop(): Int {
        return this.CameraY("", 0) - this.SceneWindowHeight() / 2
    }

    open fun CameraBorderRight(): Int {
        return this.CameraBorderLeft() + this.SceneWindowWidth()
    }

    open fun CameraBorderRight(layer: String?): Int {
        val width: Int = this.SceneWindowWidth()
        return this.CameraX(layer, 0) - width / 2 + width
    }

    open fun CameraBorderBottom(): Int {
        return this.CameraBorderTop() + this.SceneWindowHeight()
    }

    open fun CursorX(): Int {
        return this.MouseX() + this.CameraBorderLeft()
    }

    open fun CursorY(): Int {
        return this.MouseY() + this.CameraBorderTop()
    }

    open fun CursorX(layer: String?, camera: Int): Int {
        return this.MouseX() + this.CameraBorderLeft(layer, camera)
    }

    open fun CursorY(layer: String?, camera: Int): Int {
        return this.MouseY() + this.CameraBorderTop(layer, camera)
    }

    open fun Random(range: Int): Int {
        return this.randomFactory!!.getAbsoluteNextInt(range + 1)
    }

    open fun DistanceBetweenPositions(x: Double, y: Double, otherX: Double, otherY: Double): Double {
        val dx: Double = otherX - x
        val dy: Double = otherY - y
        return Math.sqrt(dx * dx + dy * dy)
    }

    open fun lerp(start: Int, end: Int, fraction: Double): Int {
        return Math.round(start.toDouble() + (end.toDouble() - start.toDouble()) * fraction).toInt()
    }

    open fun RandomWithStep(min: Double, max: Double, step: Double): Double {
        if (max <= min || step <= 0.0) {
            return min
        }
        val intervals: Double = (max - min) / step
        val choices: Double = Math.floor(intervals + Math.ulp(intervals)) + 1.0
        return Math.min(max, min + Math.floor(Math.random() * choices) * step)
    }

    open fun RandomWithStep(min: Int, max: Int, step: Int): Int {
        if (max <= min) {
            return min
        }
        val stride: Long = Math.max(1, step).toLong()
        val choices: Long = (max.toLong() - min.toLong()) / stride + 1L
        if (choices <= java.lang.Integer.MAX_VALUE.toLong()) {
            return (min.toLong() + this.Random(choices.toInt() - 1).toLong() * stride).toInt()
        }
        return (min.toLong() + (Math.random() * choices.toDouble()).toLong() * stride).toInt()
    }

    open fun RandomFloat(range: Double): Float {
        if (range <= 0.0) {
            return 0.0f
        }
        return this.Random(range)
    }

    open fun Random(range: Double): Float {
        return this.randomFactory!!.getAbsoluteNextInt((range * 1000.0).toInt()).toFloat() / 1000.0f
    }

    open fun RandomFloatInRange(min: Double, max: Double): Float {
        val next: Double = max - min
        val nextF: Float = next.toFloat() * 1000.0f
        val nextI: Int = Math.round(nextF)
        val random: Int = this.randomFactory!!.getAbsoluteNextInt(nextI)
        val randomF: Float = random.toFloat()
        val result: Float = min.toFloat() + randomF / 1000.0f
        return result
    }

    open fun RandomFloatInRange(min: Float, max: Float): Float {
        val nextF: Float = (max - min) * 1000.0f
        val nextI: Int = Math.round(nextF)
        val random: Int = this.randomFactory!!.getAbsoluteNextInt(nextI)
        val randomF: Float = random.toFloat()
        val result: Float = min + randomF / 1000.0f
        return result
    }

    open fun Variable(value: Int): Int {
        return value
    }

    open fun Variable(value: Float): Float {
        return value
    }

    open fun Variable(value: Double): Double {
        return value
    }

    open fun Variable(value: String?): String? {
        return value
    }

    open fun VariableString(string: String?): String? {
        return string
    }

    open fun VariableString(anyType: Any?): String? {
        return anyType!!.toString()
    }

    open fun VariableString(value: Int): Int {
        return value
    }

    open fun VariableChildCount(array: Array<String?>?): Int {
        return array!!.size
    }

    open fun VariableChildCount(array: IntArray?): Int {
        return array!!.size
    }

    open fun GlobalVariable(value: String?): String? {
        return value
    }

    open fun GlobalVariable(value: Float): Float {
        return value
    }

    open fun GlobalVariable(value: Long): Long {
        return value
    }

    open fun GlobalVariable(value: Int): Int {
        return value
    }

    open fun GlobalVariableString(value: Int): String? {
        return java.lang.Integer.toString(value)
    }

    open fun GlobalVariableString(value: Long): String? {
        return java.lang.Long.toString(value)
    }

    open fun GlobalVariableString(value: String?): String? {
        return value
    }

    open fun GlobalVariableChildCount(array: Array<String?>?): Int {
        return array!!.size
    }

    open fun GlobalVariableChildCount(array: IntArray?): Int {
        return array!!.size
    }

    open fun GlobalVariableChildCount(array: LongArray?): Int {
        return array!!.size
    }

    open fun GlobalVarToJSON(value: String?): String? {
        return value
    }

    open fun GlobalVarToJSON(value: Int): String? {
        return java.lang.Integer.toString(value)
    }

    open fun GlobalVarToJSON(value: Long): String? {
        return java.lang.Long.toString(value)
    }

    open fun ToJSONType(value: GDStructure?): Int {
        return value!!.getJSONType()
    }

    open fun ToJSON(value: GDStructure?): String? {
        return value!!.toJSONAsString()
    }

    open fun ToJSON(value: String?): String? {
        return value
    }

    open fun ToJSON(value: Int): String? {
        return java.lang.Integer.toString(value)
    }

    open fun ToJSON(value: Long): String? {
        return java.lang.Long.toString(value)
    }

    open fun SceneInstancesCount(size: Int): Int {
        return size
    }

    open fun MouseX(): Int {
        return this.gameGlobalsFactory!!.point.getX()
    }

    open fun MouseY(): Int {
        return this.gameGlobalsFactory!!.point.getY()
    }

    open fun MouseX(layer: String?, camera: Int): Int {
        val zoom: Double = if (GDSceneGlobals.hasCurrent()) GDSceneGlobals.current()!!.instructions.cameraZoom(layer) else 1.0
        val offset: Int = this.MouseX() - this.SceneWindowWidth() / 2
        return this.CameraX(layer, camera) + Math.round(offset.toDouble() / zoom).toInt()
    }

    open fun MouseY(layer: String?, camera: Int): Int {
        val zoom: Double = if (GDSceneGlobals.hasCurrent()) GDSceneGlobals.current()!!.instructions.cameraZoom(layer) else 1.0
        val offset: Int = this.MouseY() - this.SceneWindowHeight() / 2
        return this.CameraY(layer, camera) + Math.round(offset.toDouble() / zoom).toInt()
    }

    open fun CameraCenterX(): Int {
        return this.CameraX("", 0)
    }

    open fun CameraCenterY(): Int {
        return this.CameraY("", 0)
    }

    open fun CameraCenterX(layer: String?): Int {
        return this.CameraX(layer, 0)
    }

    open fun CameraCenterY(layer: String?): Int {
        return this.CameraY(layer, 0)
    }

    open fun CameraCenterX(layer: String?, camera: Int): Int {
        return this.CameraX(layer, camera)
    }

    open fun CameraCenterY(layer: String?, camera: Int): Int {
        return this.CameraY(layer, camera)
    }

    open fun CameraX(): Int {
        return this.CameraX("", 0)
    }

    open fun CameraX(layer: String?, camera: Int): Int {
        return (if (GDSceneGlobals.hasCurrent()) GDSceneGlobals.current()!!.instructions.cameraLeft(layer) else 0) + this.SceneWindowWidth() / 2
    }

    open fun CameraY(layer: String?, camera: Int): Int {
        return (if (GDSceneGlobals.hasCurrent()) GDSceneGlobals.current()!!.instructions.cameraTop(layer) else 0) + this.SceneWindowHeight() / 2
    }

    open fun CameraWidth(): Int {
        return this.CameraWidth("", 0)
    }

    open fun CameraHeight(): Int {
        return this.CameraHeight("", 0)
    }

    open fun CameraWidth(layer: String?, camera: Int): Int {
        return this.SceneWindowWidth()
    }

    open fun CameraHeight(layer: String?, camera: Int): Int {
        return this.SceneWindowHeight()
    }

    open fun TimerElapsedTime(timeDelayHelper: TimeDelayHelper?): Long {
        return timeDelayHelper!!.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime) / 1000L
    }

    open fun GetArgumentAsNumber(value: Int): Int {
        return value
    }

    open fun trunc(value: Double): Int {
        return value.toInt()
    }

    open fun floor(value: Int): Int {
        return value
    }

    open fun floor(value: Long): Float {
        return value.toFloat()
    }

    open fun floor(value: Float): Float {
        return Math.floor(value.toDouble()).toFloat()
    }

    open fun floor(value: Double): Int {
        return Math.floor(value).toInt()
    }

    open fun mod(value: Double, mod: Double): Float {
        return (value % mod).toFloat()
    }

    open fun mod(value: Int, mod: Int): Int {
        return value % mod
    }

    open fun XFromAngleAndDistance(degrees: Double, distance: Double): Double {
        return distance * Math.cos(Math.toRadians(degrees))
    }

    open fun YFromAngleAndDistance(degrees: Double, distance: Double): Double {
        return distance * Math.sin(Math.toRadians(degrees))
    }

    open fun AngleDifference(first: Double, second: Double): Double {
        return Math.IEEEremainder(first - second, 360.0)
    }

    open fun AngleBetweenPositions(x1: Double, y1: Double, x2: Double, y2: Double): Double {
        return Math.toDegrees(Math.atan2(y2 - y1, x2 - x1))
    }

    open fun clamp(value: Int, minimum: Int, maximum: Int): Int {
        return Math.min(maximum, Math.max(minimum, value))
    }

    open fun round(value: Int): Int {
        return value
    }

    open fun round(value: Long): Long {
        return value
    }

    open fun round(value: Double): Long {
        return Math.round(value)
    }

    open fun round(value: Float): Float {
        return Math.round(value).toFloat()
    }

    open fun abs(value: Int): Int {
        return Math.abs(value)
    }

    open fun abs(value: Double): Double {
        return Math.abs(value)
    }

    open fun abs(value: Float): Float {
        return Math.abs(value)
    }

    open fun log2(value: Int): Double {
        return Math.log(value.toDouble())
    }

    open fun sqrt(value: Double): Double {
        return Math.sqrt(value)
    }

    open fun sin(angle: Double): Double {
        return Math.sin(angle)
    }

    open fun cos(angle: Double): Double {
        return Math.cos(angle)
    }

    open fun min(first: Double, second: Double): Double {
        return Math.min(first, second)
    }

    open fun max(first: Double, second: Double): Double {
        return Math.max(first, second)
    }

    open fun min(min: Int, max: Int): Int {
        return Math.min(min, max)
    }

    open fun max(min: Int, max: Int): Int {
        return Math.max(min, max)
    }

    open fun ceil(value: Double): Int {
        return Math.ceil(value).toInt()
    }

    open fun ToRad(angdeg: Double): Double {
        return angdeg
    }

    open fun Time(field: String?): Long {
        val now: Date = Date()
        when (field!!) {
            "timestamp" -> {
                return now.getTime()
            }
            "hour" -> {
                return now.getHours().toLong()
            }
            "min" -> {
                return now.getMinutes().toLong()
            }
            "sec" -> {
                return now.getSeconds().toLong()
            }
            "mday" -> {
                return now.getDate().toLong()
            }
            "mon" -> {
                return now.getMonth().toLong()
            }
            "year" -> {
                return now.getYear().toLong()
            }
            "wday" -> {
                return now.getDay().toLong()
            }
            "yday" -> {
                return (now.getTime() - Date(now.getYear(), 0, 0).getTime()) / 86400000L
            }
            else -> {
                return 0L
            }
        }
        throw IllegalStateException()
    }

    open fun TimeFromStart(): Long {
        return this.globalsGameTickTimeDelayHelper.getTimeFromStart() / 100L
    }

    open fun NewLine(): String? {
        return this.commonSeps!!.NEW_LINE
    }

    open fun LastTouchId(): Int {
        return 0
    }

    open fun LastEndedTouchId(): Int {
        return 0
    }

    open fun StartedTouchCount(): Int {
        return GDSceneGlobals.current()!!.instructions.startedTouches()
    }

    open fun StartedTouchId(index: Int): Int {
        return GDSceneGlobals.current()!!.instructions.startedId(index)
    }

    open fun TouchX(touchId: Int): Int {
        return GDSceneGlobals.current()!!.instructions.touchCoordinate(touchId, true)
    }

    open fun TouchY(touchId: Int): Int {
        return GDSceneGlobals.current()!!.instructions.touchCoordinate(touchId, false)
    }

    open fun TouchX(touchId: Int, name: String?, unknown: Int): Int {
        return this.TouchX(touchId) + GDSceneGlobals.current()!!.instructions.cameraLeft(name)
    }

    open fun TouchY(touchId: Int, name: String?, unknown: Int): Int {
        return this.TouchY(touchId) + GDSceneGlobals.current()!!.instructions.cameraTop(name)
    }

    open fun ToNumber(string: String?): Float {
        return java.lang.Float.parseFloat(string)
    }

    open fun StrLength(string: String?): Int {
        return string!!.length
    }

    open fun StrFind(string: String?, key: String?): Int {
        return string!!.indexOf(key!!)
    }

    open fun StrReplaceAll(string: String?, find: String?, replace: String?): String? {
        return (string!! as java.lang.String).replace(find, replace)
    }

    open fun SubStr(string: String?, startIndex: Int, endIndex: Int): String? {
        return string!!.substring(startIndex, endIndex)
    }

    open fun ToString(value: String?): String? {
        return value
    }

    open fun ToString(value: Int): String? {
        if (this.abs(value) > 499) {
            return java.lang.Integer.toString(value)
        } else {
            return this.smallIntegerSingletonFactory!!.getString(value)
        }
        throw IllegalStateException()
    }

    open fun ToString(value: Long): String? {
        return java.lang.Long.toString(value)
    }

    open fun LargeNumberToString(value: Long): String? {
        return java.lang.Long.toString(value)
    }

    open fun LargeNumberToString(value: Float): String? {
        return java.lang.Long.toString(value.toLong())
    }

    private val fStringMaker: StringMaker = StringMaker()

    open fun ToString(value: Float): String? {
        this.fStringMaker.delete(0, this.fStringMaker.length())
        return this.fStringMaker.appendfloat(value).toString()
    }

    open fun ToNotString(value: Int): Int {
        return value
    }

}


