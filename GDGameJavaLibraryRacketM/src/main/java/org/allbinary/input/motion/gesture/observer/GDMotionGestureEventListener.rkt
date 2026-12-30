#lang racket/base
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

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./BaseMotionGestureEventListener.rkt")
(provide (all-defined-out))
(provide (all-from-out "./BaseMotionGestureEventListener.rkt"))

(define GDMotionGestureEventListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener")
    (field [f_initialized #f])
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onMotionGestureEvent_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onScrolledMotionGestureEvent_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn (void))))))
(define (GDMotionGestureEventListener.jclassValue) GDMotionGestureEventListener%)
(JR.registerType "GDMotionGestureEventListener" GDMotionGestureEventListener%)

(define GDMotionGestureEventListener.jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER 'jnone)
(define (GDMotionGestureEventListener.jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER)
  (when (eq? GDMotionGestureEventListener.jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER 'jnone) (set! GDMotionGestureEventListener.jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER (GDMotionGestureEventListener.jnew_0)))
  GDMotionGestureEventListener.jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER)
(define (GDMotionGestureEventListener.jsetstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER value) (set! GDMotionGestureEventListener.jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER value))

(define (GDMotionGestureEventListener.jinit_0 this)
    (set-field! f_initialized this #f)
  (void))
(define (GDMotionGestureEventListener.jnew_0)
  (define this (new GDMotionGestureEventListener% [jclass "GDMotionGestureEventListener"]))
  (GDMotionGestureEventListener.jinit_0 this)
  this)



