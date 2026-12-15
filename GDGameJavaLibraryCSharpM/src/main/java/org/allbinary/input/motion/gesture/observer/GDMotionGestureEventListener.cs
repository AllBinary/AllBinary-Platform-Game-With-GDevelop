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

using System;
using System.Linq;
using AllBinaryEventObject = org.allbinary.logic.util.@event.AllBinaryEventObject;

namespace org.allbinary.input.motion.gesture.observer;

public class GDMotionGestureEventListener : BaseMotionGestureEventListener
{
    public static readonly GDMotionGestureEventListener NULL_GD_MOTION_GESTURE_EVENT_LISTENER = new GDMotionGestureEventListener();
    public bool initialized = false;
    public virtual void onEvent(AllBinaryEventObject eventObject)
    {
    }

    public virtual void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }

    public virtual void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }

}

