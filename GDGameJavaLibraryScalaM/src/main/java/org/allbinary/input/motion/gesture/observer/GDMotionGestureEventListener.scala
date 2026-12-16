/*  * AllBinary Open License Version 1  * Copyright (c) 2026 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.input.motion.gesture.observer

import _root_.org.allbinary.logic.util.event.AllBinaryEventObject

/**  *  * @author User  */
class GDMotionGestureEventListener extends BaseMotionGestureEventListener {
    import _root_.org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener.{NULL_GD_MOTION_GESTURE_EVENT_LISTENER as _, *}
    def NULL_GD_MOTION_GESTURE_EVENT_LISTENER : GDMotionGestureEventListener = _root_.org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER

    var initialized : Boolean = false

    override def onEvent(eventObject : AllBinaryEventObject) : Unit = {
    }

    override def onMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Unit = {
    }

    override def onScrolledMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Unit = {
    }

}

object GDMotionGestureEventListener {
    val NULL_GD_MOTION_GESTURE_EVENT_LISTENER : GDMotionGestureEventListener = new GDMotionGestureEventListener()

}


