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

(defclass ResetAnimationBehavior (JObject)
  ())

(defvar ResetAnimationBehavior.jcell_instance :jnone)
(defun ResetAnimationBehavior.jstatic_instance ()
  (when (eq ResetAnimationBehavior.jcell_instance :jnone) (setf ResetAnimationBehavior.jcell_instance (ResetAnimationBehavior.jnew_0)))
  ResetAnimationBehavior.jcell_instance)
(defun (setf ResetAnimationBehavior.jstatic_instance) (value) (setf ResetAnimationBehavior.jcell_instance value))

(defun ResetAnimationBehavior.jnew_0 ()
  (let ((this (make-instance 'ResetAnimationBehavior)))
    (ResetAnimationBehavior.jinit_0 this)
    this))

(defun ResetAnimationBehavior.jinit_0 (this)
  this)

    
(defun ResetAnimationBehavior.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ResetAnimationBehavior.jstatic_instance)))))

    
(unless (fboundp 'jm_resetAnimation_2) (defgeneric jm_resetAnimation_2 (this p1 p2)))
(defmethod jm_resetAnimation_2 ((this ResetAnimationBehavior) _indexedAnimationInterfaceArray _animationIndex)
  (declare (ignorable this _indexedAnimationInterfaceArray _animationIndex))
  (let ()
    (block jreturn
        (jm_setFrame_1 (aref _indexedAnimationInterfaceArray _animationIndex) 0))))


(JR.classPackage "ResetAnimationBehavior" "org.allbinary.game.layer")

