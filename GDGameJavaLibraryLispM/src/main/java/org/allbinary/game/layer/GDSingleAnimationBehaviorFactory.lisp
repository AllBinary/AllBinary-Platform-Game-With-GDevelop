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

(defclass GDSingleAnimationBehaviorFactory (GDAnimationBehaviorBaseFactory)
  ())

(defvar GDSingleAnimationBehaviorFactory.jcell_instance :jnone)
(defun GDSingleAnimationBehaviorFactory.jstatic_instance ()
  (when (eq GDSingleAnimationBehaviorFactory.jcell_instance :jnone) (setf GDSingleAnimationBehaviorFactory.jcell_instance (GDSingleAnimationBehaviorFactory.jnew_0)))
  GDSingleAnimationBehaviorFactory.jcell_instance)
(defun (setf GDSingleAnimationBehaviorFactory.jstatic_instance) (value) (setf GDSingleAnimationBehaviorFactory.jcell_instance value))

(defun GDSingleAnimationBehaviorFactory.jnew_0 ()
  (let ((this (make-instance 'GDSingleAnimationBehaviorFactory)))
    (GDSingleAnimationBehaviorFactory.jinit_0 this)
    this))

(defun GDSingleAnimationBehaviorFactory.jinit_0 (this)
  (JR.superInit "GDAnimationBehaviorBaseFactory" 0 this)
  this)

    
(defun GDSingleAnimationBehaviorFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDSingleAnimationBehaviorFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_create_0) (defgeneric jm_create_0 (this)))
(defmethod jm_create_0 ((this GDSingleAnimationBehaviorFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (GDSingleAnimationBehavior.jnew_0)))))
(JR.inheritStatics "GDSingleAnimationBehaviorFactory" "GDAnimationBehaviorBaseFactory")


(JR.classPackage "GDSingleAnimationBehaviorFactory" "org.allbinary.game.layer")

