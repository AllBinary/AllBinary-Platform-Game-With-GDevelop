;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.layer.special

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TempMovementBehaviorFactory (JObject)
  ((f_movementBehavior :initform nil)))

(defvar TempMovementBehaviorFactory.jcell_instance :jnone)
(defun TempMovementBehaviorFactory.jstatic_instance ()
  (when (eq TempMovementBehaviorFactory.jcell_instance :jnone) (setf TempMovementBehaviorFactory.jcell_instance (TempMovementBehaviorFactory.jnew_0)))
  TempMovementBehaviorFactory.jcell_instance)
(defun (setf TempMovementBehaviorFactory.jstatic_instance) (value) (setf TempMovementBehaviorFactory.jcell_instance value))

(defun TempMovementBehaviorFactory.jnew_0 ()
  (let ((this (make-instance 'TempMovementBehaviorFactory)))
    (TempMovementBehaviorFactory.jinit_0 this)
    this))

(defun TempMovementBehaviorFactory.jinit_0 (this)
    (setf (slot-value this 'f_movementBehavior) (TempMovementBehavior.jstatic_NULL_TEMP_MOVEMENT_BEHAVIOR))
  this)

    
(defun TempMovementBehaviorFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (TempMovementBehaviorFactory.jstatic_instance)))))


(JR.classPackage "TempMovementBehaviorFactory" "org.allbinary.game.layer.special")

