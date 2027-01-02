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
package org.allbinary.input.motion.gesture.observer

import org.allbinary.logic.util.event.AllBinaryEventObject

open class GDMotionGestureEventListener : java.lang.Object, BaseMotionGestureEventListener {
    companion object {
        @JvmField val NULL_GD_MOTION_GESTURE_EVENT_LISTENER: GDMotionGestureEventListener = GDMotionGestureEventListener()

    }

    constructor() : super()

    @JvmField var initialized: Boolean = false

    public override fun onEvent(eventObject: AllBinaryEventObject) {
    }

    public override fun onMotionGestureEvent(motionGestureEvent: MotionGestureEvent) {
    }

    public override fun onScrolledMotionGestureEvent(motionGestureEvent: MotionGestureEvent) {
    }

}


