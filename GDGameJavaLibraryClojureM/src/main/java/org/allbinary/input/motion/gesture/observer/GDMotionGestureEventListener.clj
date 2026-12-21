;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.input.motion.gesture.observer

(ns GDMotionGestureEventListener)

(JR/register 'GDMotionGestureEventListener nil '[BaseMotionGestureEventListener])

(def jsv_NULL_GD_MOTION_GESTURE_EVENT_LISTENER (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER [] (JR/ensure-init jclinit-state jclinit) @jsv_NULL_GD_MOTION_GESTURE_EVENT_LISTENER)
(defn jstatic_set_NULL_GD_MOTION_GESTURE_EVENT_LISTENER [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NULL_GD_MOTION_GESTURE_EVENT_LISTENER v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NULL_GD_MOTION_GESTURE_EVENT_LISTENER (GDMotionGestureEventListener/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :initialized false)
    (JR/fset this :initialized false)
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDMotionGestureEventListener)] (jinit_0 o) o))

    
(defn jm_onEvent_1 [this p_eventObject]
  (let [ l_eventObject p_eventObject]
        nil))
(JR/signature 'GDMotionGestureEventListener :jm_onEvent_1 "Lorg/allbinary/logic/util/event/AllBinaryEventObject;" 'jm_onEvent_1)

    
(defn jm_onMotionGestureEvent_1 [this p_motionGestureEvent]
  (let [ l_motionGestureEvent p_motionGestureEvent]
        nil))
(JR/signature 'GDMotionGestureEventListener :jm_onMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onMotionGestureEvent_1)

    
(defn jm_onScrolledMotionGestureEvent_1 [this p_motionGestureEvent]
  (let [ l_motionGestureEvent p_motionGestureEvent]
        nil))
(JR/signature 'GDMotionGestureEventListener :jm_onScrolledMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onScrolledMotionGestureEvent_1)



