;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.input.motion.gesture.observer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDMotionGestureEventListener (JObject)
  ((f_initialized :initform nil)))

(JR.registerInterfaces (quote GDMotionGestureEventListener) (quote (BaseMotionGestureEventListener )))

(defvar GDMotionGestureEventListener.jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER :jnone)
(defun GDMotionGestureEventListener.jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER ()
  (when (eq GDMotionGestureEventListener.jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER :jnone) (setf GDMotionGestureEventListener.jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER (GDMotionGestureEventListener.jnew_0)))
  GDMotionGestureEventListener.jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER)
(defun (setf GDMotionGestureEventListener.jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER) (value) (setf GDMotionGestureEventListener.jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER value))

(defun GDMotionGestureEventListener.jnew_0 ()
  (let ((this (make-instance 'GDMotionGestureEventListener)))
    (GDMotionGestureEventListener.jinit_0 this)
    this))

(defun GDMotionGestureEventListener.jinit_0 (this)
    (setf (slot-value this 'f_initialized) nil)
  this)

    
(unless (fboundp 'jm_onEvent_1) (defgeneric jm_onEvent_1 (this p1)))
(defmethod jm_onEvent_1 ((this GDMotionGestureEventListener) _eventObject)
  (declare (ignorable this _eventObject))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_onMotionGestureEvent_1) (defgeneric jm_onMotionGestureEvent_1 (this p1)))
(defmethod jm_onMotionGestureEvent_1 ((this GDMotionGestureEventListener) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_onScrolledMotionGestureEvent_1) (defgeneric jm_onScrolledMotionGestureEvent_1 (this p1)))
(defmethod jm_onScrolledMotionGestureEvent_1 ((this GDMotionGestureEventListener) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDMotionGestureEventListener" "BaseMotionGestureEventListener")


(JR.classPackage "GDMotionGestureEventListener" "org.allbinary.input.motion.gesture.observer")

