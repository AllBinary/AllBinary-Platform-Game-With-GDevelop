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

(defclass TempMapMovementBehavior (TempMovementBehavior)
  ())

(defvar TempMapMovementBehavior.jcell_instance :jnone)
(defun TempMapMovementBehavior.jstatic_instance ()
  (when (eq TempMapMovementBehavior.jcell_instance :jnone) (setf TempMapMovementBehavior.jcell_instance (TempMapMovementBehavior.jnew_0)))
  TempMapMovementBehavior.jcell_instance)
(defun (setf TempMapMovementBehavior.jstatic_instance) (value) (setf TempMapMovementBehavior.jcell_instance value))

(defun TempMapMovementBehavior.jnew_0 ()
  (let ((this (make-instance 'TempMapMovementBehavior)))
    (TempMapMovementBehavior.jinit_0 this)
    this))

(defun TempMapMovementBehavior.jinit_0 (this)
  (JR.superInit "TempMovementBehavior" 0 this)
  this)

    
(defun TempMapMovementBehavior.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (TempMapMovementBehavior.jstatic_instance)))))
(JR.inheritStatics "TempMapMovementBehavior" "TempMovementBehavior")


(JR.classPackage "TempMapMovementBehavior" "org.allbinary.game.layer.special")

