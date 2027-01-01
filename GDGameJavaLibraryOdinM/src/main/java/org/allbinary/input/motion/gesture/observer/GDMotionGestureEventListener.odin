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
package allbinary
// jpackage org.allbinary.input.motion.gesture.observer
// jimport org.allbinary.logic.util.event.AllBinaryEventObject

// jclass GDMotionGestureEventListener extends Object implements BaseMotionGestureEventListener
// jfield GDMotionGestureEventListener initialized
GDMotionGestureEventListener__sinit: i64 = 0;
GDMotionGestureEventListener__sv_NULL_GD_MOTION_GESTURE_EVENT_LISTENER: i64 = 0;
GDMotionGestureEventListener__sget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER :: proc() -> i64 { if GDMotionGestureEventListener__sinit != 1 { GDMotionGestureEventListener__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDMotionGestureEventListener__sv_NULL_GD_MOTION_GESTURE_EVENT_LISTENER); }
GDMotionGestureEventListener__sset_NULL_GD_MOTION_GESTURE_EVENT_LISTENER :: proc(v: i64) -> i64 { if GDMotionGestureEventListener__sinit != 1 { GDMotionGestureEventListener__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDMotionGestureEventListener__sv_NULL_GD_MOTION_GESTURE_EVENT_LISTENER, v); return v; }
GDMotionGestureEventListener__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDMotionGestureEventListener__sv_NULL_GD_MOTION_GESTURE_EVENT_LISTENER, GDMotionGestureEventListener__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDMotionGestureEventListener__clinit :: proc() -> i64 {
    if GDMotionGestureEventListener__sinit != 0 { return jr_classInitAgain(GDMotionGestureEventListener__sinit, "org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener"); }
    GDMotionGestureEventListener__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDMotionGestureEventListener__sinit = 2; return 0; }
    GDMotionGestureEventListener__sbody();
    if jexc != 0 { GDMotionGestureEventListener__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDMotionGestureEventListener__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDMotionGestureEventListener__uset_initialized(this, 0);
    jr_tpop(jfm);
    return 0;
}
GDMotionGestureEventListener__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDMotionGestureEventListener__initFields(this);
}
GDMotionGestureEventListener__new_0 :: proc() -> i64 {
    if GDMotionGestureEventListener__sinit != 1 { GDMotionGestureEventListener__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDMotionGestureEventListener, jsize_GDMotionGestureEventListener);
    GDMotionGestureEventListener__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDMotionGestureEventListener__m_onEvent_1 :: proc(this: i64, p_eventObject: i64) -> i64 {
    l_eventObject: i64 = p_eventObject;
    return 0;
}
GDMotionGestureEventListener__m_onMotionGestureEvent_1 :: proc(this: i64, p_motionGestureEvent: i64) -> i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    return 0;
}
GDMotionGestureEventListener__m_onScrolledMotionGestureEvent_1 :: proc(this: i64, p_motionGestureEvent: i64) -> i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    return 0;
}

