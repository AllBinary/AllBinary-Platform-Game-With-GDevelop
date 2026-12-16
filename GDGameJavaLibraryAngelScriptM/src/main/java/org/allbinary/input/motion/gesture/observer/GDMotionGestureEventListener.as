/*
 * 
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
// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer

class GDMotionGestureEventListener : JObjectBase, BaseMotionGestureEventListener
{
    bool initialized;

    // Java field initializers run after the super constructor
    void jfields_GDMotionGestureEventListener()
    {
    this.initialized = false;
    }

    GDMotionGestureEventListener@ jinit_GDMotionGestureEventListener()
    {
        this.jfields_GDMotionGestureEventListener();
        return this;
    }
    

    void onEvent(AllBinaryEventObject@ eventObject)
    {
    }
    

    void onMotionGestureEvent(MotionGestureEvent@ motionGestureEvent)
    {
    }
    

    void onScrolledMotionGestureEvent(MotionGestureEvent@ motionGestureEvent)
    {
    }
}

namespace GDMotionGestureEventListener
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER = GDMotionGestureEventListener().jinit_GDMotionGestureEventListener();
    }

    GDMotionGestureEventListener@ jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
    GDMotionGestureEventListener@ get_NULL_GD_MOTION_GESTURE_EVENT_LISTENER() property { jclinit(); return jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER; }
    void set_NULL_GD_MOTION_GESTURE_EVENT_LISTENER(GDMotionGestureEventListener@ value) property { jclinit(); @jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER = value; }
}

