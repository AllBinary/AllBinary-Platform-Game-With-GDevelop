/* Generated Code Do Not Modify */
package org.allbinary.game.layer.form

import _root_.org.allbinary.game.input.event.DownKeyEventListenerInterface
import _root_.org.allbinary.game.input.event.GameKeyEvent
import _root_.org.allbinary.game.input.event.RawKeyEventListener
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import _root_.org.allbinary.logic.util.event.AllBinaryEventObject

class GDForm() extends RawKeyEventListener with DownKeyEventListenerInterface {

    override def onEventRaw(keyCode : Int, deviceId : Int, repeated : Boolean) : Unit = {
    }

    def submit() : Unit = {
    }

    def open() : Unit = {
    }

    def close() : Unit = {
    }

    //@Override
    def onMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Unit = {
    }

    //@Override
    def onPressGameKeyEvent(gameKeyEvent : GameKeyEvent) : Unit = {
    }

    //@Override
    def onDownGameKeyEvent(gameKeyEvent : GameKeyEvent) : Unit = {
    }

    override def onDownKeyEvent(keyInteger : GameKeyEvent) : Unit = {
    }

    override def onDownKey(keyInteger : Integer) : Unit = {
    }

    //@Override
    def onUpGameKeyEvent(gameKeyEvent : GameKeyEvent) : Unit = {
    }

    override def onEvent(eventObject : AllBinaryEventObject) : Unit = {
    }

    def append(gameLayerAsItem : GDGameLayer) : Int = {
        return -1
    }

    def delete(itemNum : Int) : Unit = {
    }

    def deleteAll() : Unit = {
    }

    def get(itemNum : Int) : GDGameLayer = {
        throw new RuntimeException()
    }

    def getHeight() : Int = {
        return -1
    }

    def getWidth() : Int = {
        return -1
    }

    def insert(itemNum : Int, gameLayerAsItem : GDGameLayer) : Unit = {
    }

    def set(itemNum : Int, gameLayerAsItem : GDGameLayer) : Unit = {
    }

    def setItemStateListener(iListener : GDGameLayerItemStateListener) : Unit = {
    }

    def size() : Int = {
        return 0
    }

    def fireItemStateListener(gameLayerAsItem : GDGameLayer) : Unit = {
    }

    def fireItemStateListener() : Unit = {
    }

    def hideNotify() : Unit = {
    }

    def keyPressed(keyCode : Int) : Unit = {
    }

    //@Override
    def keyReleased(keyCode : Int) : Unit = {
    }

    //@Override
    def keyRepeated(keyCode : Int) : Unit = {
    }

    //@Override
    def keyPressedByDevice(keyCode : Int, deviceId : Int) : Unit = {
    }

    //@Override
    def keyReleasedByDevice(keyCode : Int, deviceId : Int) : Unit = {
    }

    def showNotify() : Unit = {
    }

    def traverse(keyCode : Int, top : Int, bottom : Int) : Int = {
        return -1
    }

    private def getTopVisibleIndex(top : Int) : Int = {
        return -1
    }

    private def getBottomVisibleIndex(bottom : Int) : Int = {
        return -1
    }

    private def getHeightToItem(itemIndex : Int) : Int = {
        return -1
    }

    def reset() : Unit = {
    }

}

object GDForm {
}


