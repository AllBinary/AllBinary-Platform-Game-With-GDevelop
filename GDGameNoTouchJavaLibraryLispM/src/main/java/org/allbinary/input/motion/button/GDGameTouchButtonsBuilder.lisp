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

(defclass GDGameTouchButtonsBuilder (BaseTouchInput)
  ((f_logUtil :initform nil)))

(defvar GDGameTouchButtonsBuilder.jcell_instance :jnone)
(defun GDGameTouchButtonsBuilder.jstatic_instance ()
  (when (eq GDGameTouchButtonsBuilder.jcell_instance :jnone) (setf GDGameTouchButtonsBuilder.jcell_instance (GDGameTouchButtonsBuilder.jnew_0)))
  GDGameTouchButtonsBuilder.jcell_instance)
(defun (setf GDGameTouchButtonsBuilder.jstatic_instance) (value) (setf GDGameTouchButtonsBuilder.jcell_instance value))

(defun GDGameTouchButtonsBuilder.jnew_0 ()
  (let ((this (make-instance 'GDGameTouchButtonsBuilder)))
    (GDGameTouchButtonsBuilder.jinit_0 this)
    this))

(defun GDGameTouchButtonsBuilder.jinit_0 (this)
  (JR.superInit "BaseTouchInput" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun GDGameTouchButtonsBuilder.jm_getInstance_1 (_sensorGameUpdateProcessor)
  (declare (ignorable _sensorGameUpdateProcessor))
  (let ()
    (block jreturn
        (return-from jreturn (GDGameTouchButtonsBuilder.jstatic_instance)))))

    
(unless (fboundp 'jm_build_0) (defgeneric jm_build_0 (this)))
(defmethod jm_build_0 ((this GDGameTouchButtonsBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "build"))))
(JR.inheritStatics "GDGameTouchButtonsBuilder" "BaseTouchInput")


(JR.classPackage "GDGameTouchButtonsBuilder" "org.allbinary.input.motion.button")

