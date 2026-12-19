# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GDMotionGestureEventListener
(var jproto nil)
(var jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER :jnone)
(var jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER nil)
(var jsetstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER nil)
(var jnew_0 nil)
(var jm_onEvent nil)
(var jm_onMotionGestureEvent nil)
(var jm_onScrolledMotionGestureEvent nil)

(set jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER (fn jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER []
  (when (= jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER :jnone) (set jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER (jnew_0)))
  jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER))
(set jsetstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER (fn jsetstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER [value] (set jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDMotionGestureEventListener" :jname "org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener" :f_initialized false} jproto))
    (put this :f_initialized false)
    this))

    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
    nil))
    
(set jm_onMotionGestureEvent (fn jm_onMotionGestureEvent [this _motionGestureEvent]
    nil))
    
(set jm_onScrolledMotionGestureEvent (fn jm_onScrolledMotionGestureEvent [this _motionGestureEvent]
    nil))

(set jproto @{:java-type "GDMotionGestureEventListener" :java-interfaces ["BaseMotionGestureEventListener" ] :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent :jm_onMotionGestureEvent jm_onMotionGestureEvent :types_jm_onMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onMotionGestureEvent_1 jm_onMotionGestureEvent :jm_onScrolledMotionGestureEvent jm_onScrolledMotionGestureEvent :types_jm_onScrolledMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onScrolledMotionGestureEvent_1 jm_onScrolledMotionGestureEvent})


