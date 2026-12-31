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

(defclass GDAnimationBehaviorBaseFactory (JObject)
  ())

(defvar GDAnimationBehaviorBaseFactory.jcell_instance :jnone)
(defun GDAnimationBehaviorBaseFactory.jstatic_instance ()
  (when (eq GDAnimationBehaviorBaseFactory.jcell_instance :jnone) (setf GDAnimationBehaviorBaseFactory.jcell_instance (GDAnimationBehaviorBaseFactory.jnew_0)))
  GDAnimationBehaviorBaseFactory.jcell_instance)
(defun (setf GDAnimationBehaviorBaseFactory.jstatic_instance) (value) (setf GDAnimationBehaviorBaseFactory.jcell_instance value))

(defun GDAnimationBehaviorBaseFactory.jnew_0 ()
  (let ((this (make-instance 'GDAnimationBehaviorBaseFactory)))
    (GDAnimationBehaviorBaseFactory.jinit_0 this)
    this))

(defun GDAnimationBehaviorBaseFactory.jinit_0 (this)
  this)

    
(defun GDAnimationBehaviorBaseFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDAnimationBehaviorBaseFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_create_0) (defgeneric jm_create_0 (this)))
(defmethod jm_create_0 ((this GDAnimationBehaviorBaseFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (GDAnimationBehaviorBase.jm_getInstance_0)))))


(JR.classPackage "GDAnimationBehaviorBaseFactory" "org.allbinary.game.layer")

