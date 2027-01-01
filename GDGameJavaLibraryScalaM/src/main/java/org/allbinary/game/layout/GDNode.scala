/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import _root_.org.allbinary.game.input.event.GameKeyEvent
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.input.motion.gesture.MotionGestureInput
import _root_.org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import _root_.org.allbinary.logic.NullUtil
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.thread.NullRunnable

/**  *  * @author User  */
class GDNode(param_name : Int) {

    val logUtil : LogUtil = LogUtil.getInstance()

    val commonStrings : CommonStrings = CommonStrings.getInstance()

    private val nodeStatsFactory : BaseGDNodeStats = GDNodeStatsFactory.getInstance()

    var currentRunnable : Runnable = NullRunnable.getInstance()

    // The next Else observes this result before evaluating its own conditions.
    var matchedForElse : Boolean = scala.compiletime.uninitialized

    private var name : Int = scala.compiletime.uninitialized

    //Constructor
    {
        val name : Int = param_name
        //logUtil.put(commonStrings.START + name, this, commonStrings.CONSTRUCTOR);
        this.name = name
        this.init()
    }

    def init() : Unit = {
    }

    def reset() : Unit = {
        this.currentRunnable = NullRunnable.getInstance()
    }

    def process() : Boolean = {
        return true
    }

    //This call is for mapping extension params to normal params - currently for each event/condition/action type
    def processExtensionParams(objecArray : Array[Object], intArray : Array[Int], longArray : Array[Long], floatArray : Array[Float]) : Boolean = {
        return true
    }

    def processStats() : Unit = {
        this.nodeStatsFactory.push(2, this.name)
    }

    def processStatsE() : Unit = {
        this.nodeStatsFactory.push(3, this.name)
    }

    def processReleased() : Boolean = {
        this.processReleasedStats()
        return true
    }

    def processReleasedStats() : Unit = {
        this.nodeStatsFactory.push(4, this.name)
    }

    def processGameKey(gameKeyEvent : GameKeyEvent) : Boolean = {
        return false
    }

    def processReleased(gameKeyEvent : GameKeyEvent) : Boolean = {
        return false
    }

    def processKeyAsInteger(keyAsInteger : Integer) : Boolean = {
        return false
    }

    def processReleased(keyAsInteger : Integer) : Boolean = {
        return false
    }

    def processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Boolean = {
        return false
    }

    def processScrolling(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Boolean = {
        return false
    }

    def processMotionStats(motionGestureEvent : MotionGestureEvent) : Unit = {
        this.nodeStatsFactory.push(5, this.name)
    }

    def processIndex(index : Int) : Boolean = {
        return false
    }

    def processIndexStats(index : Int) : Unit = {
        this.nodeStatsFactory.push(6, this.name)
    }

    def processEnd() : Unit = {
    }

    def processIndexEnd(index : Int, createIndex : Int) : Unit = {
    }

    def processEndStats() : Unit = {
        this.nodeStatsFactory.push(7, this.name)
    }

    def processCreate() : Boolean = {
        if (true) {
            throw new RuntimeException()
        }
        return true
    }

    def processCreateWithGDObject(gdObject : GDObject) : Boolean = {
        if (true) {
            throw new RuntimeException()
        }
        return true
    }

    def processCreateByName(gdObject : GDObject, createString : String, createIndex : Int) : Boolean = {
        if (true) {
            throw new RuntimeException()
        }
        return true
    }

    def processCreateGD(gameLayerArray : Array[GDGameLayer]) : Boolean = {
        if (true) {
            throw new RuntimeException()
        }
        return true
    }

    def processCreateStats(gdObject : GDObject) : Unit = {
        this.nodeStatsFactory.push(10, this.name)
    }

    def processReleasedStats(gdObject : GDObject) : Unit = {
        this.nodeStatsFactory.push(11, this.name)
    }

    def processGD(gameLayerArray : Array[GDGameLayer]) : Boolean = {
        this.processGDStats(gameLayerArray)
        return false
    }

    def processGDStats(gameLayerArray : Array[GDGameLayer]) : Unit = {
        this.nodeStatsFactory.push(14, this.name)
    }

    //Overridden by generated nodes so Kotlin has a method to override
    def processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Unit = {
        throw new RuntimeException()
    }

    def processGDObject(gdObject : GDObject, x : Int, y : Int) : Unit = {
        throw new RuntimeException()
    }

    def processSub() : Unit = {
        throw new RuntimeException()
    }

    def processMotionSub(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Unit = {
        throw new RuntimeException()
    }

    def processArraySub(gameLayerArray : Array[GDGameLayer]) : Unit = {
        throw new RuntimeException()
    }

    def processC() : Boolean = {
        throw new RuntimeException()
    }

    //This is used by functions
    def getReturnValue() : Object = {
        return NullUtil.getInstance().NULL_OBJECT
    }

    def getName() : Long = {
        return this.name
    }

}

object GDNode {
}


