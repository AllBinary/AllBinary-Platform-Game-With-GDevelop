;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ResetRotationAnimationBehavior (ResetAnimationBehavior)
  ((f_frameUtil :initform nil)))

(defvar ResetRotationAnimationBehavior.jcell_instance :jnone)
(defun ResetRotationAnimationBehavior.jstatic_instance ()
  (when (eq ResetRotationAnimationBehavior.jcell_instance :jnone) (setf ResetRotationAnimationBehavior.jcell_instance (ResetRotationAnimationBehavior.jnew_0)))
  ResetRotationAnimationBehavior.jcell_instance)
(defun (setf ResetRotationAnimationBehavior.jstatic_instance) (value) (setf ResetRotationAnimationBehavior.jcell_instance value))

(defun ResetRotationAnimationBehavior.jnew_0 ()
  (let ((this (make-instance 'ResetRotationAnimationBehavior)))
    (ResetRotationAnimationBehavior.jinit_0 this)
    this))

(defun ResetRotationAnimationBehavior.jinit_0 (this)
  (JR.superInit "ResetAnimationBehavior" 0 this)
    (setf (slot-value this 'f_frameUtil) (FrameUtil.jm_getInstance_0))
  this)

    
(defun ResetRotationAnimationBehavior.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ResetRotationAnimationBehavior.jstatic_instance)))))

    
(unless (fboundp 'jm_resetAnimation_2) (defgeneric jm_resetAnimation_2 (this p1 p2)))
(defmethod jm_resetAnimation_2 ((this ResetRotationAnimationBehavior) _indexedAnimationInterfaceArray _animationIndex)
  (declare (ignorable this _indexedAnimationInterfaceArray _animationIndex))
  (let ()
    (block jreturn
        (jm_setFrame_1 (aref _indexedAnimationInterfaceArray _animationIndex) (jm_getFrameForAngle_2 (JR.lexicalField this 'f_frameUtil) (JR.i16 0) 1)))))
(JR.inheritStatics "ResetRotationAnimationBehavior" "ResetAnimationBehavior")


(JR.classPackage "ResetRotationAnimationBehavior" "org.allbinary.game.layer")

