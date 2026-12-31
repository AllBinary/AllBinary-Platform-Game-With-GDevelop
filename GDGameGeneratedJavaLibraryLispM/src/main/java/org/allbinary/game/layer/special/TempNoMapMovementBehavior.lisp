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

(defclass TempNoMapMovementBehavior (TempMovementBehavior)
  ())

(defvar TempNoMapMovementBehavior.jcell_instance :jnone)
(defun TempNoMapMovementBehavior.jstatic_instance ()
  (when (eq TempNoMapMovementBehavior.jcell_instance :jnone) (setf TempNoMapMovementBehavior.jcell_instance (TempNoMapMovementBehavior.jnew_0)))
  TempNoMapMovementBehavior.jcell_instance)
(defun (setf TempNoMapMovementBehavior.jstatic_instance) (value) (setf TempNoMapMovementBehavior.jcell_instance value))

(defun TempNoMapMovementBehavior.jnew_0 ()
  (let ((this (make-instance 'TempNoMapMovementBehavior)))
    (TempNoMapMovementBehavior.jinit_0 this)
    this))

(defun TempNoMapMovementBehavior.jinit_0 (this)
  (JR.superInit "TempMovementBehavior" 0 this)
  this)

    
(defun TempNoMapMovementBehavior.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (TempNoMapMovementBehavior.jstatic_instance)))))
(JR.inheritStatics "TempNoMapMovementBehavior" "TempMovementBehavior")


(JR.classPackage "TempNoMapMovementBehavior" "org.allbinary.game.layer.special")

