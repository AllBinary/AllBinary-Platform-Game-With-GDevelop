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

import org.allbinary.string.CommonStrings
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.input.event.GameKeyEvent
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import org.allbinary.input.motion.gesture.MotionGestureInput
import org.allbinary.thread.NullRunnable
import org.allbinary.logic.NullUtil

open class GDNode : java.lang.Object {
    @JvmField val logUtil: LogUtil = LogUtil.getInstance()

    @JvmField val commonStrings: CommonStrings = CommonStrings.getInstance()

    private val nodeStatsFactory: BaseGDNodeStats? = GDNodeStatsFactory.getInstance()

    @JvmField var currentRunnable: Runnable = NullRunnable.getInstance()

    @JvmField var matchedForElse: Boolean = false

    private var name: Int = 0

    constructor(name: Int) : super() {
        this.name = name
        this.init()
    }

    open fun init() {
    }

    open fun reset() {
        this.currentRunnable = NullRunnable.getInstance()
    }

    open fun process(): Boolean {
        return true
    }

    open fun processExtensionParams(objecArray: Array<Any?>, intArray: IntArray, longArray: LongArray, floatArray: FloatArray): Boolean {
        return true
    }

    open fun processStats() {
        this.nodeStatsFactory!!.push(2, this.name)
    }

    open fun processStatsE() {
        this.nodeStatsFactory!!.push(3, this.name)
    }

    open fun processReleased(): Boolean {
        this.processReleasedStats()
        return true
    }

    open fun processReleasedStats() {
        this.nodeStatsFactory!!.push(4, this.name)
    }

    open fun processGameKey(gameKeyEvent: GameKeyEvent): Boolean {
        return false
    }

    open fun processReleased(gameKeyEvent: GameKeyEvent): Boolean {
        return false
    }

    open fun processKeyAsInteger(keyAsInteger: Int): Boolean {
        return false
    }

    open fun processReleased(keyAsInteger: Int): Boolean {
        return false
    }

    open fun processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput): Boolean {
        return false
    }

    open fun processScrolling(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput): Boolean {
        return false
    }

    open fun processMotionStats(motionGestureEvent: MotionGestureEvent) {
        this.nodeStatsFactory!!.push(5, this.name)
    }

    open fun processIndex(index: Int): Boolean {
        return false
    }

    open fun processIndexStats(index: Int) {
        this.nodeStatsFactory!!.push(6, this.name)
    }

    open fun processEnd() {
    }

    open fun processIndexEnd(index: Int, createIndex: Int) {
    }

    open fun processEndStats() {
        this.nodeStatsFactory!!.push(7, this.name)
    }

    open fun processCreate(): Boolean {
        if (true) {
            throw RuntimeException()
        }
        return true
    }

    open fun processCreateWithGDObject(gdObject: GDObject): Boolean {
        if (true) {
            throw RuntimeException()
        }
        return true
    }

    open fun processCreateByName(gdObject: GDObject, createString: String, createIndex: Int): Boolean {
        if (true) {
            throw RuntimeException()
        }
        return true
    }

    open fun processCreateGD(gameLayerArray: Array<GDGameLayer?>): Boolean {
        if (true) {
            throw RuntimeException()
        }
        return true
    }

    open fun processCreateStats(gdObject: GDObject) {
        this.nodeStatsFactory!!.push(10, this.name)
    }

    open fun processReleasedStats(gdObject: GDObject) {
        this.nodeStatsFactory!!.push(11, this.name)
    }

    open fun processGD(gameLayerArray: Array<GDGameLayer?>): Boolean {
        this.processGDStats(gameLayerArray)
        return false
    }

    open fun processGDStats(gameLayerArray: Array<GDGameLayer?>) {
        this.nodeStatsFactory!!.push(14, this.name)
    }

    open fun processGDGameLayer(gameLayer: GDGameLayer, x: Int, y: Int) {
        throw RuntimeException()
    }

    open fun processGDObject(gdObject: GDObject, x: Int, y: Int) {
        throw RuntimeException()
    }

    open fun processSub() {
        throw RuntimeException()
    }

    open fun processMotionSub(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) {
        throw RuntimeException()
    }

    open fun processArraySub(gameLayerArray: Array<GDGameLayer?>) {
        throw RuntimeException()
    }

    open fun processC(): Boolean {
        throw RuntimeException()
    }

    open fun getReturnValue(): Any? {
        return NullUtil.getInstance().NULL_OBJECT
    }

    open fun getName(): Long {
        return this.name.toLong()
    }

}


