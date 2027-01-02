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
package org.allbinary.input.motion.gesture.observer

import org.allbinary.game.canvas.ABToGBUtil
import org.allbinary.logic.util.event.AllBinaryEventObject
import org.allbinary.game.layer.AllBinaryGameLayerManager
import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
import org.allbinary.string.CommonStrings
import org.allbinary.logic.communication.log.ForcedLogUtil
import org.allbinary.graphics.GPoint
import org.allbinary.layer.Layer
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.input.motion.gesture.MotionGestureInput
import org.allbinary.math.RectangleCollisionUtil
import org.allbinary.logic.string.StringMaker
import org.allbinary.logic.string.StringUtil
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory

open class GDGameMotionGestureListener : java.lang.Object, MotionGestureEventListener {
    @JvmField val logUtil: LogUtil = LogUtil.getInstance()

    private val commonStrings: CommonStrings? = CommonStrings.getInstance()

    private val rectangleCollisionUtil: RectangleCollisionUtil? = RectangleCollisionUtil.getInstance()

    private var gameLayerDraggedList: BasicArrayList? = BasicArrayListD()

    constructor() : super() {
        this.logUtil.putF(this.commonStrings!!.START, this, this.commonStrings!!.CONSTRUCTOR)
    }

    public override fun onEvent(eventObject: AllBinaryEventObject) {
        ForcedLogUtil.log(this.commonStrings!!.NOT_IMPLEMENTED, this)
    }

    public override fun onUpMotionGestureEvent(ev: MotionGestureEvent) {
        this.onMotionGestureEvent(ev)
    }

    public override fun onDownMotionGestureEvent(ev: MotionGestureEvent) {
        this.onMotionGestureEvent(ev)
    }

    public override fun onLeftMotionGestureEvent(ev: MotionGestureEvent) {
        this.onMotionGestureEvent(ev)
    }

    public override fun onRightMotionGestureEvent(ev: MotionGestureEvent) {
        this.onMotionGestureEvent(ev)
    }

    public override fun onDiagonalDownRightMotionGestureEvent(ev: MotionGestureEvent) {
        this.onMotionGestureEvent(ev)
    }

    public override fun onDiagonalDownLeftMotionGestureEvent(ev: MotionGestureEvent) {
        this.onMotionGestureEvent(ev)
    }

    public override fun onDiagonalUpRightMotionGestureEvent(ev: MotionGestureEvent) {
        this.onMotionGestureEvent(ev)
    }

    public override fun onDiagonalUpLeftMotionGestureEvent(ev: MotionGestureEvent) {
        this.onMotionGestureEvent(ev)
    }

    public override fun onScrolledMotionGestureEvent(motionGestureEvent: MotionGestureEvent) {
    }

    public override fun onPressedMotionGestureEvent(ev: MotionGestureEvent) {
        val abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
        val allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        val point: GPoint = ev.getCurrentPoint()
        val size: Int = allBinaryGameLayerManager.getSize()
        var draggableGameLayer: CollidableDestroyableDamageableLayer? = null
        var index: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                index++
            }
            if (!(index < size)) {
                break
            }
            if (!(allBinaryGameLayerManager.getLayerAt(index) is CollidableDestroyableDamageableLayer)) {
                continue
            }
            draggableGameLayer = allBinaryGameLayerManager.getLayerAt(index) as CollidableDestroyableDamageableLayer
            if (this.gameLayerDraggedList!!.size() == 0) {
                if (draggableGameLayer!!.isDraggable) {
                    if (this.rectangleCollisionUtil!!.isInside(draggableGameLayer!!.getXP(), draggableGameLayer!!.getYP(), draggableGameLayer!!.getX2(), draggableGameLayer!!.getY2(), point.getX(), point.getY())) {
                        draggableGameLayer!!.isDropped = false
                        draggableGameLayer!!.isDragged = true
                        this.gameLayerDraggedList!!.add(draggableGameLayer!!)
                    }
                }
            }
        }
    }

    public override fun released(ev: MotionGestureEvent) {
        try {
            val size: Int = this.gameLayerDraggedList!!.size()
            var draggableGameLayer: CollidableDestroyableDamageableLayer? = null
            var index: Int = 0
            while (index < size) {
                draggableGameLayer = this.gameLayerDraggedList!!.get(index) as CollidableDestroyableDamageableLayer
                draggableGameLayer!!.isDragged = false
                draggableGameLayer!!.isDropped = true
                index++
            }
            this.gameLayerDraggedList!!.clear()
        } catch (e: Exception) {
            val stringBuffer: StringMaker = StringMaker()
            stringBuffer.append(this.commonStrings!!.EXCEPTION_LABEL)
            stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()))
            this.logUtil.put(stringBuffer.toString(), this, "release", e)
        }
    }

    public override fun onMotionGestureEvent(ev: MotionGestureEvent) {
        try {
            val motionGestureInput: MotionGestureInput = ev.getMotionGesture()
            if (motionGestureInput === TouchMotionGestureFactory.getInstance().PRESSED) {
                this.onPressedMotionGestureEvent(ev)
            } else if (motionGestureInput === TouchMotionGestureFactory.getInstance().RELEASED) {
                this.released(ev)
            }
        } catch (e: Exception) {
            val stringBuffer: StringMaker = StringMaker()
            stringBuffer.append(this.commonStrings!!.EXCEPTION_LABEL)
            stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()))
            this.logUtil.put(stringBuffer.toString(), this, "onMotionGestureEvent", e)
        }
    }

}


