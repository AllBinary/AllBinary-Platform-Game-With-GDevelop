/*  * AllBinary Open License Version 1  * Copyright (c) 2026 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout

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

    private val fStringMaker : StringMaker = new StringMaker()

    def TimeDelta() : Double = {
        return this.globalsGameTickTimeDelayHelper.timeDelta * 0.001
    }

    def SceneWindowWidth() : Int = {
        return this.gameTickDisplayInfoSingleton.getLastWidth()
    }

    def SceneWindowHeight() : Int = {
        return this.gameTickDisplayInfoSingleton.getLastHeight()
    }

    def Random(range : Int) : Int = {
        return this.randomFactory.getAbsoluteNextInt(range + 1)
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

    def MouseX(string : String, value : Int) : Int = {
        return this.gameGlobalsFactory.point.getX()
    }

    def MouseY(string : String, value : Int) : Int = {
        return this.gameGlobalsFactory.point.getY()
    }

    def CameraX(string : String, value : Int) : Int = {
        return 0
    }

    def CameraY(string : String, value : Int) : Int = {
        return 0
    }

    def CameraWidth(string : String, value : Int) : Int = {
        return this.gameTickDisplayInfoSingleton.getLastWidth()
    }

    def TimerElapsedTime(timeDelayHelper : TimeDelayHelper) : Long = {
        return timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime) / 1000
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

    def mod(value : Int, mod : Int) : Int = {
        return value % mod
    }

    def round(value : Int) : Int = {
        return value
    }

    def round(value : Long) : Long = {
        return value
    }

    def round(value : Float) : Float = {
        return Math.round(value).toFloat
    }

    def abs(value : Int) : Int = {
        return Math.abs(value)
    }

    def abs(value : Float) : Float = {
        return Math.abs(value)
    }

    def log2(value : Int) : Double = {
        return Math.log(value.toDouble)
    }

    def sin(angle : Double) : Double = {
        return Math.sin(angle)
    }

    def cos(angle : Double) : Double = {
        return Math.cos(angle)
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

    def TouchX(touchId : Int, name : String, unknown : Int) : Int = {
        return 0
    }

    def TouchY(touchId : Int, name : String, unknown : Int) : Int = {
        return 0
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


