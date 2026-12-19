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

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDMotionGestureEventListener is JObject {
  javaClassName { "org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener" }

    static NULL_GD_MOTION_GESTURE_EVENT_LISTENER {
    if (__NULL_GD_MOTION_GESTURE_EVENT_LISTENER_set == null) {
      __NULL_GD_MOTION_GESTURE_EVENT_LISTENER_set = true
      __NULL_GD_MOTION_GESTURE_EVENT_LISTENER = GDMotionGestureEventListener.new()
    }
    return __NULL_GD_MOTION_GESTURE_EVENT_LISTENER
  }
  static NULL_GD_MOTION_GESTURE_EVENT_LISTENER=(value) {
    __NULL_GD_MOTION_GESTURE_EVENT_LISTENER_set = true
    __NULL_GD_MOTION_GESTURE_EVENT_LISTENER = value
  }
  initialized { _initialized }
  initialized=(value) { _initialized = value }

  initZeroes_GDMotionGestureEventListener() {
    _initialized = false
  }
  initFields_GDMotionGestureEventListener() {
        _initialized = false
  }

  construct new() {
    initZeroes_GDMotionGestureEventListener()
    super()
    initFields_GDMotionGestureEventListener()
  }
    

    onEvent(eventObject) {
    }
    

    onMotionGestureEvent(motionGestureEvent) {
    }
    

    onScrolledMotionGestureEvent(motionGestureEvent) {
    }
}


