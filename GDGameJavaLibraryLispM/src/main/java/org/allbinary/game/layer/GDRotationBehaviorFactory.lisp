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

(defclass GDRotationBehaviorFactory (GDAnimationBehaviorBaseFactory)
  ())

(defvar GDRotationBehaviorFactory.jcell_instance :jnone)
(defun GDRotationBehaviorFactory.jstatic_instance ()
  (when (eq GDRotationBehaviorFactory.jcell_instance :jnone) (setf GDRotationBehaviorFactory.jcell_instance (GDRotationBehaviorFactory.jnew_0)))
  GDRotationBehaviorFactory.jcell_instance)
(defun (setf GDRotationBehaviorFactory.jstatic_instance) (value) (setf GDRotationBehaviorFactory.jcell_instance value))

(defun GDRotationBehaviorFactory.jnew_0 ()
  (let ((this (make-instance 'GDRotationBehaviorFactory)))
    (GDRotationBehaviorFactory.jinit_0 this)
    this))

(defun GDRotationBehaviorFactory.jinit_0 (this)
  (JR.superInit "GDAnimationBehaviorBaseFactory" 0 this)
  this)

    
(defun GDRotationBehaviorFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDRotationBehaviorFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_create_0) (defgeneric jm_create_0 (this)))
(defmethod jm_create_0 ((this GDRotationBehaviorFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (GDRotationBehavior.jnew_0)))))
(JR.inheritStatics "GDRotationBehaviorFactory" "GDAnimationBehaviorBaseFactory")


(JR.classPackage "GDRotationBehaviorFactory" "org.allbinary.game.layer")

