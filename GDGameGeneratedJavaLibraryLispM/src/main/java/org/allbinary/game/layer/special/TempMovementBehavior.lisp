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

(defclass TempMovementBehavior (JObject)
  ())

(defvar TempMovementBehavior.jcell_NULL_TEMP_MOVEMENT_BEHAVIOR :jnone)
(defun TempMovementBehavior.jstatic_NULL_TEMP_MOVEMENT_BEHAVIOR ()
  (when (eq TempMovementBehavior.jcell_NULL_TEMP_MOVEMENT_BEHAVIOR :jnone) (setf TempMovementBehavior.jcell_NULL_TEMP_MOVEMENT_BEHAVIOR (TempMovementBehavior.jnew_0)))
  TempMovementBehavior.jcell_NULL_TEMP_MOVEMENT_BEHAVIOR)
(defun (setf TempMovementBehavior.jstatic_NULL_TEMP_MOVEMENT_BEHAVIOR) (value) (setf TempMovementBehavior.jcell_NULL_TEMP_MOVEMENT_BEHAVIOR value))

(defun TempMovementBehavior.jnew_0 ()
  (let ((this (make-instance 'TempMovementBehavior)))
    (TempMovementBehavior.jinit_0 this)
    this))

(defun TempMovementBehavior.jinit_0 (this)
  this)


(JR.classPackage "TempMovementBehavior" "org.allbinary.game.layer.special")

