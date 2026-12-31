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

(defclass GDSoftJoystickAnimationBehaviorBaseFactory (GDAnimationBehaviorBaseFactory)
  ())

(defvar GDSoftJoystickAnimationBehaviorBaseFactory.jcell_instance :jnone)
(defun GDSoftJoystickAnimationBehaviorBaseFactory.jstatic_instance ()
  (when (eq GDSoftJoystickAnimationBehaviorBaseFactory.jcell_instance :jnone) (setf GDSoftJoystickAnimationBehaviorBaseFactory.jcell_instance (GDSoftJoystickAnimationBehaviorBaseFactory.jnew_0)))
  GDSoftJoystickAnimationBehaviorBaseFactory.jcell_instance)
(defun (setf GDSoftJoystickAnimationBehaviorBaseFactory.jstatic_instance) (value) (setf GDSoftJoystickAnimationBehaviorBaseFactory.jcell_instance value))

(defun GDSoftJoystickAnimationBehaviorBaseFactory.jnew_0 ()
  (let ((this (make-instance 'GDSoftJoystickAnimationBehaviorBaseFactory)))
    (GDSoftJoystickAnimationBehaviorBaseFactory.jinit_0 this)
    this))

(defun GDSoftJoystickAnimationBehaviorBaseFactory.jinit_0 (this)
  (JR.superInit "GDAnimationBehaviorBaseFactory" 0 this)
  this)

    
(defun GDSoftJoystickAnimationBehaviorBaseFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDSoftJoystickAnimationBehaviorBaseFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_create_0) (defgeneric jm_create_0 (this)))
(defmethod jm_create_0 ((this GDSoftJoystickAnimationBehaviorBaseFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (GDSoftJoystickAnimationBehavior.jnew_0)))))
(JR.inheritStatics "GDSoftJoystickAnimationBehaviorBaseFactory" "GDAnimationBehaviorBaseFactory")


(JR.classPackage "GDSoftJoystickAnimationBehaviorBaseFactory" "org.allbinary.game.layer")

