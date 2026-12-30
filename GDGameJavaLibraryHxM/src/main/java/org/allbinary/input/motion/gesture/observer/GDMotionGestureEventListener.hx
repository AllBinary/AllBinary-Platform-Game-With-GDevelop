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
package org.allbinary.input.motion.gesture.observer;

import org.allbinary.logic.util.event.AllBinaryEventObject;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDMotionGestureEventListener implements BaseMotionGestureEventListener {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GD_MOTION_GESTURE_EVENT_LISTENER = new GDMotionGestureEventListener();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_GD_MOTION_GESTURE_EVENT_LISTENER : GDMotionGestureEventListener;
    private static function get_NULL_GD_MOTION_GESTURE_EVENT_LISTENER() : GDMotionGestureEventListener { ensureJavaStaticFields(); return jvalue_NULL_GD_MOTION_GESTURE_EVENT_LISTENER; }
    public static var NULL_GD_MOTION_GESTURE_EVENT_LISTENER(get, never) : GDMotionGestureEventListener
    #else
    public static final NULL_GD_MOTION_GESTURE_EVENT_LISTENER : GDMotionGestureEventListener = new GDMotionGestureEventListener()
    #end
    ;
    public var initialized : Bool = false;
    public function onEvent(eventObject : AllBinaryEventObject) : Void {
    }

    public function onMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Void {
    }

    public function onScrolledMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Void {
    }

    public function new() {
    }
}

