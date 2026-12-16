/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *  * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *  * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *  * Created By: Travis Berthelot  *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.form

import _root_.org.allbinary.game.input.KeyInterface
import _root_.org.allbinary.game.input.event.DownGameKeyEventListenerInterface
import _root_.org.allbinary.game.input.event.DownKeyEventListenerInterface
import _root_.org.allbinary.game.input.event.GameKeyEvent
import _root_.org.allbinary.game.input.event.GameKeyEventListenerInterface
import _root_.org.allbinary.game.input.event.RawKeyEventListener
import _root_.org.allbinary.game.input.event.UpGameKeyEventListenerInterface
import _root_.org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
import _root_.org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import _root_.org.allbinary.logic.util.event.AllBinaryEventObject

/**  *  * @author User  */
class GDFormInput extends KeyInterface with DownGameKeyEventListenerInterface with BaseMotionGestureEventListener with RawKeyEventListener with DownKeyEventListenerInterface {

    override def onEventRaw(keyCode : Int, deviceId : Int, repeated : Boolean) : Unit = {
    }

    override def onEvent(eventObject : AllBinaryEventObject) : Unit = {
    }

    //@Override
    def onPressGameKeyEvent(gameKeyEvent : GameKeyEvent) : Unit = {
    }

    override def onDownGameKeyEvent(gameKeyEvent : GameKeyEvent) : Unit = {
    }

    override def onDownKeyEvent(keyInteger : GameKeyEvent) : Unit = {
    }

    override def onDownKey(keyInteger : Integer) : Unit = {
    }

    def onUpGameKeyEvent(gameKeyEvent : GameKeyEvent) : Unit = {
    }

    override def onMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Unit = {
    }

    override def onScrolledMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Unit = {
    }

    override def keyPressed(keyCode : Int) : Unit = {
    }

    override def keyReleased(keyCode : Int) : Unit = {
    }

    //    }
    override def keyPressedByDevice(keyCode : Int, deviceId : Int) : Unit = {
    }

    override def keyReleasedByDevice(keyCode : Int, deviceId : Int) : Unit = {
    }

    //@Override
    def reset() : Unit = {
    }

}

object GDFormInput {
}


