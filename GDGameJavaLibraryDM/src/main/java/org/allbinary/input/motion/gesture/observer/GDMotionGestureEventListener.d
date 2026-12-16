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
module org_allbinary_input_motion_gesture_observer_GDMotionGestureEventListener;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;

class GDMotionGestureEventListener : JObjectBase, org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener.BaseMotionGestureEventListener
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias BaseMotionGestureEventListener = org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener.BaseMotionGestureEventListener;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    bool initialized = false;
    private static __gshared GDMotionGestureEventListener jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
    static ref GDMotionGestureEventListener NULL_GD_MOTION_GESTURE_EVENT_LISTENER() { jclinit(); return jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER = new GDMotionGestureEventListener();
}
    

    void onEvent(AllBinaryEventObject eventObject)
    {
    }
    

    void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }
    

    void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }
}

