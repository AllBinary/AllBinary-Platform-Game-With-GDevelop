/*  * AllBinary Open License Version 1  * Copyright (c) 2026 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import _root_.java.util.Date
import _root_.org.allbinary.game.canvas.GDSceneGlobals
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.canvas.GameGlobalsFactory
import _root_.org.allbinary.game.configuration.persistance.GDStructure
import _root_.org.allbinary.game.rand.MyRandomFactory
import _root_.org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import _root_.org.allbinary.logic.math.SmallIntegerSingletonFactory
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.string.CommonSeps
import _root_.org.allbinary.time.GameTickTimeDelayHelper
import _root_.org.allbinary.time.TimeDelayHelper

/**  *  * @author User  */
class GDUtil {
    import _root_.org.allbinary.game.layout.GDUtil.{*}

    private val commonSeps : CommonSeps = CommonSeps.getInstance()

    private val smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()

    private val randomFactory : MyRandomFactory = MyRandomFactory.getInstance()

    private val gameGlobalsFactory : GameGlobalsFactory = GameGlobalsFactory.getInstance()

    private val gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()

    val globalsGameTickTimeDelayHelper : GameTickTimeDelayHelper = new GameTickTimeDelayHelper(System.currentTimeMillis())

    private var adaptResolution : Boolean = scala.compiletime.uninitialized

    private var resizeMode : String = ""

    private var resolutionWidth : Int = scala.compiletime.uninitialized

    private var resolutionHeight : Int = scala.compiletime.uninitialized

    private var currentSceneName : String = ""

    private val fStringMaker : StringMaker = new StringMaker()

    def TimeDelta() : Double = {
        return this.globalsGameTickTimeDelayHelper.timeDelta * 0.001
    }

    def setAdaptResolution(enabled : Boolean, projectWidth : Int, projectHeight : Int) : Unit = {
        if (enabled && (this.resolutionWidth == 0)) {
            this.setResolution(projectWidth, projectHeight)
        }
        this.adaptResolution = enabled
    }

    def setResizeMode(mode : String) : Unit = {
        this.resizeMode = mode
    }

    def mouseInsideCanvas() : Boolean = {
        val x : Int = this.MouseX()
        val y : Int = this.MouseY()
        return (((x >= 0) && (y >= 0)) && (x < this.ScreenWidth())) && (y < this.gameTickDisplayInfoSingleton.getLastHeight())
    }

    def setResolution(width : Int, height : Int) : Unit = {
        if ((width > 0) && (height > 0)) {
            this.resolutionWidth = width
            this.resolutionHeight = height
        }
    }

    def resetResolution() : Unit = {
        this.adaptResolution = false
        this.resizeMode = ""
        this.resolutionWidth = 0
        this.resolutionHeight = 0
    }

    def ScreenWidth() : Int = {
        return this.gameTickDisplayInfoSingleton.getLastWidth()
    }

    def setCurrentSceneName(name : String) : Unit = {
        this.currentSceneName = name
    }

    def CurrentSceneName() : String = {
        return this.currentSceneName
    }

    def SceneWindowWidth() : Int = {
        val physical : Int = this.gameTickDisplayInfoSingleton.getLastWidth()
        val other : Int = this.gameTickDisplayInfoSingleton.getLastHeight()
        if ((((this.adaptResolution && (this.resolutionHeight > 0)) && (physical > 0)) && (other > 0)) && ("adaptWidth".equals(this.resizeMode) || ("scaleOuter".equals(this.resizeMode) && ((physical.toLong * this.resolutionHeight) > (other.toLong * this.resolutionWidth))))) {
            return ((this.resolutionHeight.toLong * physical) / other).toInt
        }
        return (if (this.resolutionWidth > 0) this.resolutionWidth else physical)
    }

    /**      * @return the height of the window as a share of the height the game was made for      */
    def getWindowHeightScale(designHeight : Int) : Float = {
        val height : Int = this.gameTickDisplayInfoSingleton.getLastHeight()
        return (if (height > 0) (height.toFloat) / designHeight else 1.0f)
    }

    def SceneWindowHeight() : Int = {
        val physical : Int = this.gameTickDisplayInfoSingleton.getLastHeight()
        val other : Int = this.gameTickDisplayInfoSingleton.getLastWidth()
        if ((((this.adaptResolution && (this.resolutionWidth > 0)) && (physical > 0)) && (other > 0)) && ("adaptHeight".equals(this.resizeMode) || ("scaleOuter".equals(this.resizeMode) && ((physical.toLong * this.resolutionWidth) > (other.toLong * this.resolutionHeight))))) {
            return ((this.resolutionWidth.toLong * physical) / other).toInt
        }
        return (if (this.resolutionHeight > 0) this.resolutionHeight else physical)
    }

    // Event expressions can generate a different tint on every spawn.
    def createTint(argb : Int) : BasicColor = {
        return BasicColorFactory.getInstance().createInstanceA(argb & 0xff000000, argb & 0xffffff)
    }

    def RandomInRange(a : Int, b : Int) : Int = {
        return Math.min(a, b) + this.Random(Math.abs(b - a))
    }

    def CameraBorderLeft() : Int = {
        return this.CameraX("", 0) - (this.SceneWindowWidth() / 2)
    }

    def CameraBorderLeft(layer : String) : Int = {
        return this.CameraBorderLeft(layer, 0)
    }

    def CameraBorderTop(layer : String) : Int = {
        return this.CameraBorderTop(layer, 0)
    }

    def CameraBorderBottom(layer : String) : Int = {
        return this.CameraBorderBottom(layer, 0)
    }

    def CameraZoom(layer : String, camera : Int) : Double = {
        return (if (GDSceneGlobals.hasCurrent()) GDSceneGlobals.current().instructions.cameraZoom(layer) else 1.0)
    }

    def CameraBorderLeft(layer : String, camera : Int) : Int = {
        return this.CameraX(layer, camera) - (this.SceneWindowWidth() / 2)
    }

    def CameraBorderTop(layer : String, camera : Int) : Int = {
        return this.CameraY(layer, camera) - (this.SceneWindowHeight() / 2)
    }

    def CameraBorderRight(layer : String, camera : Int) : Int = {
        return this.CameraBorderLeft(layer, camera) + this.SceneWindowWidth()
    }

    def CameraBorderBottom(layer : String, camera : Int) : Int = {
        return this.CameraBorderTop(layer, camera) + this.SceneWindowHeight()
    }

    def CameraBorderTop() : Int = {
        return this.CameraY("", 0) - (this.SceneWindowHeight() / 2)
    }

    def CameraBorderRight() : Int = {
        return this.CameraBorderLeft() + this.SceneWindowWidth()
    }

    def CameraBorderRight(layer : String) : Int = {
        val width : Int = this.SceneWindowWidth()
        return (this.CameraX(layer, 0) - (width / 2)) + width
    }

    def CameraBorderBottom() : Int = {
        return this.CameraBorderTop() + this.SceneWindowHeight()
    }

    def CursorX() : Int = {
        return this.MouseX() + this.CameraBorderLeft()
    }

    def CursorY() : Int = {
        return this.MouseY() + this.CameraBorderTop()
    }

    def CursorX(layer : String, camera : Int) : Int = {
        return this.MouseX() + this.CameraBorderLeft(layer, camera)
    }

    def CursorY(layer : String, camera : Int) : Int = {
        return this.MouseY() + this.CameraBorderTop(layer, camera)
    }

    def Random(range : Int) : Int = {
        return this.randomFactory.getAbsoluteNextInt(range + 1)
    }

    def DistanceBetweenPositions(x : Double, y : Double, otherX : Double, otherY : Double) : Double = {
        val dx : Double = otherX - x
        val dy : Double = otherY - y
        return Math.sqrt((dx * dx) + (dy * dy))
    }

    def lerp(start : Int, end : Int, fraction : Double) : Int = {
        return Math.round(start + ((end.toDouble - start) * fraction)).toInt
    }

    def RandomWithStep(min : Double, max : Double, step : Double) : Double = {
        if ((max <= min) || (step <= 0)) {
            return min
        }
        val intervals : Double = (max - min) / step
        val choices : Double = Math.floor(intervals + Math.ulp(intervals)) + 1
        return Math.min(max, min + (Math.floor(Math.random() * choices) * step))
    }

    def RandomWithStep(min : Int, max : Int, step : Int) : Int = {
        if (max <= min) {
            return min
        }
        val stride : Long = Math.max(1, step)
        val choices : Long = ((max.toLong - min) / stride) + 1
        if (choices <= Integer.MAX_VALUE) {
            return (min + (this.Random(choices.toInt - 1) * stride)).toInt
        }
        return (min + ((Math.random() * choices).toLong * stride)).toInt
    }

    def RandomFloat(range : Double) : Float = {
        if (range <= 0) {
            return 0
        }
        return this.Random(range)
    }

    def Random(range : Double) : Float = {
        return (this.randomFactory.getAbsoluteNextInt((range * 1000).toInt).toFloat) / 1000
    }

    def RandomFloatInRange(min : Double, max : Double) : Float = {
        val next : Double = (max - min)
        //this.logUtil.putF("NEXT: " + next, this, this.commonStrings.PROCESS);
        val nextF : Float = next.toFloat * 1000
        //this.logUtil.putF("NEXTF: " + nextF, this, this.commonStrings.PROCESS);
        val nextI : Int = Math.round(nextF)
        //this.logUtil.putF("NEXTI: " + nextI, this, this.commonStrings.PROCESS);
        val random : Int = this.randomFactory.getAbsoluteNextInt(nextI)
        //this.logUtil.putF("RANDOM: " + random, this, this.commonStrings.PROCESS);
        val randomF : Float = random.toFloat
        //this.logUtil.putF("RANDOMF: " + randomF, this, this.commonStrings.PROCESS);
        val result : Float = min.toFloat + (randomF / 1000)
        //this.logUtil.putF("RESULT: " + result, this, this.commonStrings.PROCESS);
        return result
    }

    def RandomFloatInRange(min : Float, max : Float) : Float = {
        val nextF : Float = (max - min).toFloat * 1000
        //this.logUtil.putF("NEXTF: " + nextF, this, this.commonStrings.PROCESS);
        val nextI : Int = Math.round(nextF)
        //this.logUtil.putF("NEXTI: " + nextI, this, this.commonStrings.PROCESS);
        val random : Int = this.randomFactory.getAbsoluteNextInt(nextI)
        //this.logUtil.putF("RANDOM: " + random, this, this.commonStrings.PROCESS);
        val randomF : Float = random.toFloat
        //this.logUtil.putF("RANDOMF: " + randomF, this, this.commonStrings.PROCESS);
        val result : Float = min.toFloat + (randomF / 1000)
        //this.logUtil.putF("RESULT: " + result, this, this.commonStrings.PROCESS);
        return result
    }

    def Variable(value : Int) : Int = {
        return value
    }

    def Variable(value : Float) : Float = {
        return value
    }

    def Variable(value : Double) : Double = {
        return value
    }

    def Variable(value : String) : String = {
        return value
    }

    def VariableString(string : String) : String = {
        return string
    }

    def VariableString(anyType : Object) : String = {
        return anyType.toString()
    }

    def VariableString(value : Int) : Int = {
        return value
    }

    def VariableChildCount(array : Array[String]) : Int = {
        return array.length
    }

    def VariableChildCount(array : Array[Int]) : Int = {
        return array.length
    }

    def GlobalVariable(value : String) : String = {
        return value
    }

    def GlobalVariable(value : Float) : Float = {
        return value
    }

    def GlobalVariable(value : Long) : Long = {
        return value
    }

    def GlobalVariable(value : Int) : Int = {
        return value
    }

    def GlobalVariableString(value : Int) : String = {
        return Integer.toString(value)
    }

    def GlobalVariableString(value : Long) : String = {
        return _root_.java.lang.Long.toString(value)
    }

    def GlobalVariableString(value : String) : String = {
        return value
    }

    def GlobalVariableChildCount(array : Array[String]) : Int = {
        return array.length
    }

    def GlobalVariableChildCount(array : Array[Int]) : Int = {
        return array.length
    }

    def GlobalVariableChildCount(array : Array[Long]) : Int = {
        return array.length
    }

    def GlobalVarToJSON(value : String) : String = {
        return value
    }

    def GlobalVarToJSON(value : Int) : String = {
        return Integer.toString(value)
    }

    def GlobalVarToJSON(value : Long) : String = {
        return _root_.java.lang.Long.toString(value)
    }

    def ToJSONType(value : GDStructure) : Int = {
        return value.getJSONType()
    }

    def ToJSON(value : GDStructure) : String = {
        return value.toJSONAsString()
    }

    def ToJSON(value : String) : String = {
        return value
    }

    def ToJSON(value : Int) : String = {
        return Integer.toString(value)
    }

    def ToJSON(value : Long) : String = {
        return _root_.java.lang.Long.toString(value)
    }

    def SceneInstancesCount(size : Int) : Int = {
        return size
    }

    def MouseX() : Int = {
        return this.gameGlobalsFactory.point.getX()
    }

    def MouseY() : Int = {
        return this.gameGlobalsFactory.point.getY()
    }

    def MouseX(layer : String, camera : Int) : Int = {
        val zoom : Double = (if (GDSceneGlobals.hasCurrent()) GDSceneGlobals.current().instructions.cameraZoom(layer) else 1.0)
        val offset : Int = this.MouseX() - (this.SceneWindowWidth() / 2)
        return this.CameraX(layer, camera) + Math.round(offset / zoom).toInt
    }

    def MouseY(layer : String, camera : Int) : Int = {
        val zoom : Double = (if (GDSceneGlobals.hasCurrent()) GDSceneGlobals.current().instructions.cameraZoom(layer) else 1.0)
        val offset : Int = this.MouseY() - (this.SceneWindowHeight() / 2)
        return this.CameraY(layer, camera) + Math.round(offset / zoom).toInt
    }

    def CameraCenterX() : Int = {
        return this.CameraX("", 0)
    }

    def CameraCenterY() : Int = {
        return this.CameraY("", 0)
    }

    def CameraCenterX(layer : String) : Int = {
        return this.CameraX(layer, 0)
    }

    def CameraCenterY(layer : String) : Int = {
        return this.CameraY(layer, 0)
    }

    def CameraCenterX(layer : String, camera : Int) : Int = {
        return this.CameraX(layer, camera)
    }

    def CameraCenterY(layer : String, camera : Int) : Int = {
        return this.CameraY(layer, camera)
    }

    def CameraX() : Int = {
        return this.CameraX("", 0)
    }

    def CameraX(layer : String, camera : Int) : Int = {
        return ((if (GDSceneGlobals.hasCurrent()) GDSceneGlobals.current().instructions.cameraLeft(layer) else 0)) + (this.SceneWindowWidth() / 2)
    }

    def CameraY(layer : String, camera : Int) : Int = {
        return ((if (GDSceneGlobals.hasCurrent()) GDSceneGlobals.current().instructions.cameraTop(layer) else 0)) + (this.SceneWindowHeight() / 2)
    }

    def CameraWidth() : Int = {
        return this.CameraWidth("", 0)
    }

    def CameraHeight() : Int = {
        return this.CameraHeight("", 0)
    }

    def CameraWidth(layer : String, camera : Int) : Int = {
        return this.SceneWindowWidth()
    }

    def CameraHeight(layer : String, camera : Int) : Int = {
        return this.SceneWindowHeight()
    }

    def TimerElapsedTime(timeDelayHelper : TimeDelayHelper) : Long = {
        return timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime) / 1000
    }

    // Legacy event wrappers resolve the named argument to an integer before evaluation.
    def GetArgumentAsNumber(value : Int) : Int = {
        return value
    }

    def trunc(value : Double) : Int = {
        return value.toInt
    }

    def floor(value : Int) : Int = {
        return value
    }

    def floor(value : Long) : Float = {
        return value.toFloat
    }

    def floor(value : Float) : Float = {
        return Math.floor(value.toDouble).toFloat
    }

    def floor(value : Double) : Int = {
        return Math.floor(value).toInt
    }

    def mod(value : Double, mod : Double) : Float = {
        return (value % mod).toFloat
    }

    def mod(value : Int, mod : Int) : Int = {
        return value % mod
    }

    // The global expressions return offsets. GDObject adds its center for object expressions.
    def XFromAngleAndDistance(degrees : Double, distance : Double) : Double = {
        return distance * Math.cos(Math.toRadians(degrees))
    }

    def YFromAngleAndDistance(degrees : Double, distance : Double) : Double = {
        return distance * Math.sin(Math.toRadians(degrees))
    }

    def AngleDifference(first : Double, second : Double) : Double = {
        return Math.IEEEremainder(first - second, 360.0)
    }

    def AngleBetweenPositions(x1 : Double, y1 : Double, x2 : Double, y2 : Double) : Double = {
        return Math.toDegrees(Math.atan2(y2 - y1, x2 - x1))
    }

    def clamp(value : Int, minimum : Int, maximum : Int) : Int = {
        return Math.min(maximum, Math.max(minimum, value))
    }

    def round(value : Int) : Int = {
        return value
    }

    def round(value : Long) : Long = {
        return value
    }

    def round(value : Double) : Long = {
        return Math.round(value)
    }

    def round(value : Float) : Float = {
        return Math.round(value).toFloat
    }

    def abs(value : Int) : Int = {
        return Math.abs(value)
    }

    def abs(value : Double) : Double = {
        return Math.abs(value)
    }

    def abs(value : Float) : Float = {
        return Math.abs(value)
    }

    def log2(value : Int) : Double = {
        return Math.log(value.toDouble)
    }

    def sqrt(value : Double) : Double = {
        return Math.sqrt(value)
    }

    def sin(angle : Double) : Double = {
        return Math.sin(angle)
    }

    def cos(angle : Double) : Double = {
        return Math.cos(angle)
    }

    def min(first : Double, second : Double) : Double = {
        return Math.min(first, second)
    }

    def max(first : Double, second : Double) : Double = {
        return Math.max(first, second)
    }

    def min(min : Int, max : Int) : Int = {
        return Math.min(min, max)
    }

    def max(min : Int, max : Int) : Int = {
        return Math.max(min, max)
    }

    def ceil(value : Double) : Int = {
        return Math.ceil(value).toInt
    }

    def ToRad(angdeg : Double) : Double = {
        //return Math.toRadians(angdeg);
        return angdeg
    }

    // Date's local-time accessors match GDevelop's JS Date fields and work in GWT.
    def Time(field : String) : Long = {
        val now : Date = new Date()
        field match {
            case "timestamp" => {
                return now.getTime()
            }
            case "hour" => {
                return now.getHours()
            }
            case "min" => {
                return now.getMinutes()
            }
            case "sec" => {
                return now.getSeconds()
            }
            case "mday" => {
                return now.getDate()
            }
            case "mon" => {
                return now.getMonth()
            }
            case "year" => {
                return now.getYear()
            }
            case "wday" => {
                return now.getDay()
            }
            case "yday" => {
                return (now.getTime() - new Date(now.getYear(), 0, 0).getTime()) / 86400000L
            }
            case _ => {
                return 0
            }
        }
        throw new IllegalStateException()
    }

    def TimeFromStart() : Long = {
        return this.globalsGameTickTimeDelayHelper.getTimeFromStart() / 100
    }

    def NewLine() : String = {
        return this.commonSeps.NEW_LINE
    }

    def LastTouchId() : Int = {
        return 0
    }

    def LastEndedTouchId() : Int = {
        return 0
    }

    def StartedTouchCount() : Int = {
        return GDSceneGlobals.current().instructions.startedTouches()
    }

    def StartedTouchId(index : Int) : Int = {
        return GDSceneGlobals.current().instructions.startedId(index)
    }

    def TouchX(touchId : Int) : Int = {
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, true)
    }

    def TouchY(touchId : Int) : Int = {
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, false)
    }

    def TouchX(touchId : Int, name : String, unknown : Int) : Int = {
        return this.TouchX(touchId) + GDSceneGlobals.current().instructions.cameraLeft(name)
    }

    def TouchY(touchId : Int, name : String, unknown : Int) : Int = {
        return this.TouchY(touchId) + GDSceneGlobals.current().instructions.cameraTop(name)
    }

    def ToNumber(string : String) : Float = {
        return _root_.java.lang.Float.parseFloat(string)
    }

    def StrLength(string : String) : Int = {
        return string.length()
    }

    def StrFind(string : String, key : String) : Int = {
        return string.indexOf(key)
    }

    def StrReplaceAll(string : String, find : String, replace : String) : String = {
        return string.replace(find, replace)
    }

    def SubStr(string : String, startIndex : Int, endIndex : Int) : String = {
        return string.substring(startIndex, endIndex)
    }

    def ToString(value : String) : String = {
        return value
    }

    def ToString(value : Int) : String = {
        if (this.abs(value) > 499) {
            return Integer.toString(value)
        } else {
            return this.smallIntegerSingletonFactory.getString(value)
        }
        throw new IllegalStateException()
    }

    def ToString(value : Long) : String = {
        //this.primitiveLongUtil = new PrimitiveLongUtil(max + 1);
        return _root_.java.lang.Long.toString(value)
    }

    def LargeNumberToString(value : Long) : String = {
        //this.primitiveLongUtil = new PrimitiveLongUtil(max + 1);
        return _root_.java.lang.Long.toString(value)
    }

    def LargeNumberToString(value : Float) : String = {
        //this.primitiveLongUtil = new PrimitiveLongUtil(max + 1);
        return _root_.java.lang.Long.toString(value.toLong)
    }

    def ToString(value : Float) : String = {
        this.fStringMaker.delete(0, this.fStringMaker.length())
        return this.fStringMaker.appendfloat(value).toString()
    }

    def ToNotString(value : Int) : Int = {
        return value
    }

}

object GDUtil {
    private val instance : GDUtil = new GDUtil()

    /**      * @return the instance      */
    def getInstance() : GDUtil = {
        return GDUtil.instance
    }

}


