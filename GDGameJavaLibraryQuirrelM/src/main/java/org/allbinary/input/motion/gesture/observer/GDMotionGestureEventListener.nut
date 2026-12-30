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

::GDMotionGestureEventListener <- class(::JObject) {
    static jclassname = "GDMotionGestureEventListener";
    static jpackage = "org.allbinary.input.motion.gesture.observer";
    static jinterfaces = " BaseMotionGestureEventListener ";
    static jclinitstate = [0, "GDMotionGestureEventListener"];
    initialized = false;

    function initFields_GDMotionGestureEventListener() {
        this.initialized = false;
    }

    function jinit_GDMotionGestureEventListener_0() {
        if (::GDMotionGestureEventListener.jclinitstate[0] != 3) ::jclinit(::GDMotionGestureEventListener);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDMotionGestureEventListener();
        return this;
    }
    function staticGet_NULL_GD_MOTION_GESTURE_EVENT_LISTENER() {
        if (::GDMotionGestureEventListener.jclinitstate[0] != 3) {
            ::jclinit(::GDMotionGestureEventListener);
            if (!("GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER" in ::jstatic)) {
                ::jstatic["GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER"] <- null;
                ::jstatic["GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER"] <- ::GDMotionGestureEventListener().jinit_GDMotionGestureEventListener_0();
            }
        }
        return ::jstatic["GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER"];
    }
    function staticSet_NULL_GD_MOTION_GESTURE_EVENT_LISTENER(value) {
        if (::GDMotionGestureEventListener.jclinitstate[0] != 3) ::jclinit(::GDMotionGestureEventListener);
        ::jstatic["GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDMotionGestureEventListener, ["NULL_GD_MOTION_GESTURE_EVENT_LISTENER"]);
    }
    

    function onEvent_1(eventObject) {
    }
    

    function onMotionGestureEvent_1(motionGestureEvent) {
    }
    

    function onScrolledMotionGestureEvent_1(motionGestureEvent) {
    }
}


