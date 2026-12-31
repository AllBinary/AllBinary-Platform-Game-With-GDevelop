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

(defclass GDGameNeededTouchButtonsBuilder (BaseTouchInput)
  ((f_logUtil :initform nil)))

(defvar GDGameNeededTouchButtonsBuilder.jcell_instance :jnone)
(defun GDGameNeededTouchButtonsBuilder.jstatic_instance ()
  (when (eq GDGameNeededTouchButtonsBuilder.jcell_instance :jnone) (setf GDGameNeededTouchButtonsBuilder.jcell_instance (GDGameNeededTouchButtonsBuilder.jnew_0)))
  GDGameNeededTouchButtonsBuilder.jcell_instance)
(defun (setf GDGameNeededTouchButtonsBuilder.jstatic_instance) (value) (setf GDGameNeededTouchButtonsBuilder.jcell_instance value))

(defun GDGameNeededTouchButtonsBuilder.jnew_0 ()
  (let ((this (make-instance 'GDGameNeededTouchButtonsBuilder)))
    (GDGameNeededTouchButtonsBuilder.jinit_0 this)
    this))

(defun GDGameNeededTouchButtonsBuilder.jinit_0 (this)
  (JR.superInit "BaseTouchInput" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun GDGameNeededTouchButtonsBuilder.jm_getInstance_1 (_sensorGameUpdateProcessor)
  (declare (ignorable _sensorGameUpdateProcessor))
  (let ()
    (block jreturn
        (return-from jreturn (GDGameNeededTouchButtonsBuilder.jstatic_instance)))))

    
(unless (fboundp 'jm_build_0) (defgeneric jm_build_0 (this)))
(defmethod jm_build_0 ((this GDGameNeededTouchButtonsBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "build"))))
(JR.inheritStatics "GDGameNeededTouchButtonsBuilder" "BaseTouchInput")


(JR.classPackage "GDGameNeededTouchButtonsBuilder" "org.allbinary.input.motion.button")

