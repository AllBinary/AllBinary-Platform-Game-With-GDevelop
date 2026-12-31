;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.input.motion.button

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameNeededTouchButtonsBuilder (JObject)
  ())

(defun GDGameNeededTouchButtonsBuilder.jnew_0 ()
  (let ((this (make-instance 'GDGameNeededTouchButtonsBuilder)))
    (GDGameNeededTouchButtonsBuilder.jinit_0 this)
    this))

(defun GDGameNeededTouchButtonsBuilder.jinit_0 (this)
  this)

    
(defun GDGameNeededTouchButtonsBuilder.jm_getInstance_1 (_sensorGameUpdateProcessor)
  (declare (ignorable _sensorGameUpdateProcessor))
  (let ()
    (block jreturn
        (if (jm_isAnySensor_0 _sensorGameUpdateProcessor)
            (progn
            (return-from jreturn (GDGameNeededWithSensorTouchButtonsBuilder.jnew_0)))
            (if (jm_isMultiTouch_0 (TouchScreenFactory.jm_getInstance_0))
            (progn
            (return-from jreturn (GDGameNeededMultiTouchButtonsBuilder.jnew_0)))
            (progn
            (return-from jreturn (GDGameNeededMultiTouchButtonsBuilder.jnew_0))))))))


(JR.classPackage "GDGameNeededTouchButtonsBuilder" "org.allbinary.input.motion.button")

