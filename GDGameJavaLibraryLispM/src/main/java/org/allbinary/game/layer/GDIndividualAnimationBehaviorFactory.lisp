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

(defclass GDIndividualAnimationBehaviorFactory (GDAnimationBehaviorBaseFactory)
  ())

(defvar GDIndividualAnimationBehaviorFactory.jcell_instance :jnone)
(defun GDIndividualAnimationBehaviorFactory.jstatic_instance ()
  (when (eq GDIndividualAnimationBehaviorFactory.jcell_instance :jnone) (setf GDIndividualAnimationBehaviorFactory.jcell_instance (GDIndividualAnimationBehaviorFactory.jnew_0)))
  GDIndividualAnimationBehaviorFactory.jcell_instance)
(defun (setf GDIndividualAnimationBehaviorFactory.jstatic_instance) (value) (setf GDIndividualAnimationBehaviorFactory.jcell_instance value))

(defun GDIndividualAnimationBehaviorFactory.jnew_0 ()
  (let ((this (make-instance 'GDIndividualAnimationBehaviorFactory)))
    (GDIndividualAnimationBehaviorFactory.jinit_0 this)
    this))

(defun GDIndividualAnimationBehaviorFactory.jinit_0 (this)
  (JR.superInit "GDAnimationBehaviorBaseFactory" 0 this)
  this)

    
(defun GDIndividualAnimationBehaviorFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDIndividualAnimationBehaviorFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_create_0) (defgeneric jm_create_0 (this)))
(defmethod jm_create_0 ((this GDIndividualAnimationBehaviorFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (GDIndividualAnimationBehavior.jnew_0)))))
(JR.inheritStatics "GDIndividualAnimationBehaviorFactory" "GDAnimationBehaviorBaseFactory")


(JR.classPackage "GDIndividualAnimationBehaviorFactory" "org.allbinary.game.layer")

