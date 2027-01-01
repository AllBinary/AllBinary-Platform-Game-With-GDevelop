/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.input.motion.gesture.observer

import _root_.org.allbinary.game.canvas.ABToGBUtil
import _root_.org.allbinary.game.layer.AllBinaryGameLayerManager
import _root_.org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
import _root_.org.allbinary.graphics.GPoint
import _root_.org.allbinary.input.motion.gesture.MotionGestureInput
import _root_.org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import _root_.org.allbinary.logic.communication.log.ForcedLogUtil
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.logic.util.event.AllBinaryEventObject
import _root_.org.allbinary.math.RectangleCollisionUtil
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD

class GDGameMotionGestureListener() extends MotionGestureEventListener {

    val logUtil : LogUtil = LogUtil.getInstance()

    private val commonStrings : CommonStrings = CommonStrings.getInstance()

    private val rectangleCollisionUtil : RectangleCollisionUtil = RectangleCollisionUtil.getInstance()

    private var gameLayerDraggedList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
    }

    override def onEvent(eventObject : AllBinaryEventObject) : Unit = {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this)
    }

    override def onUpMotionGestureEvent(ev : MotionGestureEvent) : Unit = {
        this.onMotionGestureEvent(ev)
    }

    override def onDownMotionGestureEvent(ev : MotionGestureEvent) : Unit = {
        this.onMotionGestureEvent(ev)
    }

    override def onLeftMotionGestureEvent(ev : MotionGestureEvent) : Unit = {
        this.onMotionGestureEvent(ev)
    }

    override def onRightMotionGestureEvent(ev : MotionGestureEvent) : Unit = {
        this.onMotionGestureEvent(ev)
    }

    override def onDiagonalDownRightMotionGestureEvent(ev : MotionGestureEvent) : Unit = {
        this.onMotionGestureEvent(ev)
    }

    override def onDiagonalDownLeftMotionGestureEvent(ev : MotionGestureEvent) : Unit = {
        this.onMotionGestureEvent(ev)
    }

    override def onDiagonalUpRightMotionGestureEvent(ev : MotionGestureEvent) : Unit = {
        this.onMotionGestureEvent(ev)
    }

    override def onDiagonalUpLeftMotionGestureEvent(ev : MotionGestureEvent) : Unit = {
        this.onMotionGestureEvent(ev)
    }

    override def onScrolledMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Unit = {
    }

    override def onPressedMotionGestureEvent(ev : MotionGestureEvent) : Unit = {
        val abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance()
        val allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        val point : GPoint = ev.getCurrentPoint()
        //logUtil.put(point.toString(), this, "press");
        val size : Int = allBinaryGameLayerManager.getSize()
        var draggableGameLayer : CollidableDestroyableDamageableLayer = null

        {
            var index : Int = 0
            while (index < size) {
                scala.util.boundary { (continue_N73854 : scala.util.boundary.Label[Unit]) ?=>
                    //A 3D game also has its camera in the list.
                    if (!(allBinaryGameLayerManager.getLayerAt(index).isInstanceOf[CollidableDestroyableDamageableLayer])) {
                        scala.util.boundary.break()(using continue_N73854)
                    }
                    draggableGameLayer = allBinaryGameLayerManager.getLayerAt(index).asInstanceOf[CollidableDestroyableDamageableLayer]
                    if (this.gameLayerDraggedList.size() == 0) {
                        if (draggableGameLayer.isDraggable) {
                            //logUtil.putF(draggableGameLayer.toString(), this, "draggable");
                            if (this.rectangleCollisionUtil.isInside(draggableGameLayer.getXP(), draggableGameLayer.getYP(), draggableGameLayer.getX2(), draggableGameLayer.getY2(), point.getX(), point.getY())) {
                                //logUtil.putF(draggableGameLayer.toString(), this, "press");
                                draggableGameLayer.isDropped = false
                                draggableGameLayer.isDragged = true
                                this.gameLayerDraggedList.add(draggableGameLayer)
                            }
                        }
                    }
                }
                index += 1
            }
        }
    }

    override def released(ev : MotionGestureEvent) : Unit = {
        try {
            //logUtil.putF(commonStrings.START, this, "release");
            val size : Int = this.gameLayerDraggedList.size()
            var draggableGameLayer : CollidableDestroyableDamageableLayer = null

            {
                var index : Int = 0
                while (index < size) {
                    draggableGameLayer = this.gameLayerDraggedList.get(index).asInstanceOf[CollidableDestroyableDamageableLayer]
                    draggableGameLayer.isDragged = false
                    draggableGameLayer.isDropped = true
                    index += 1
                }
            }
            this.gameLayerDraggedList.clear()
        } catch {
            case e : Exception => {
                val stringBuffer : StringMaker = new StringMaker()
                stringBuffer.append(this.commonStrings.EXCEPTION_LABEL)
                stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()))
                this.logUtil.put(stringBuffer.toString(), this, "release", e)
            }
        }
    }

    override def onMotionGestureEvent(ev : MotionGestureEvent) : Unit = {
        try {
            val motionGestureInput : MotionGestureInput = ev.getMotionGesture()
            if (motionGestureInput eq TouchMotionGestureFactory.getInstance().PRESSED) {
                this.onPressedMotionGestureEvent(ev)
            } else if (motionGestureInput eq TouchMotionGestureFactory.getInstance().RELEASED) {
                this.released(ev)
            }
        } catch {
            case e : Exception => {
                val stringBuffer : StringMaker = new StringMaker()
                stringBuffer.append(this.commonStrings.EXCEPTION_LABEL)
                stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()))
                this.logUtil.put(stringBuffer.toString(), this, "onMotionGestureEvent", e)
            }
        }
    }

}

object GDGameMotionGestureListener {
}


