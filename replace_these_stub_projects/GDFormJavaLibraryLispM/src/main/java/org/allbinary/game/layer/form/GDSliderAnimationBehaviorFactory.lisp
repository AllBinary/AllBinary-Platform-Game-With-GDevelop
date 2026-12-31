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
;;;; package org.allbinary.game.layer.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDSliderAnimationBehaviorFactory (GDAnimationBehaviorBaseFactory)
  ())

(defvar GDSliderAnimationBehaviorFactory.jcell_instance :jnone)
(defun GDSliderAnimationBehaviorFactory.jstatic_instance ()
  (when (eq GDSliderAnimationBehaviorFactory.jcell_instance :jnone) (setf GDSliderAnimationBehaviorFactory.jcell_instance (GDSliderAnimationBehaviorFactory.jnew_0)))
  GDSliderAnimationBehaviorFactory.jcell_instance)
(defun (setf GDSliderAnimationBehaviorFactory.jstatic_instance) (value) (setf GDSliderAnimationBehaviorFactory.jcell_instance value))

(defun GDSliderAnimationBehaviorFactory.jnew_0 ()
  (let ((this (make-instance 'GDSliderAnimationBehaviorFactory)))
    (GDSliderAnimationBehaviorFactory.jinit_0 this)
    this))

(defun GDSliderAnimationBehaviorFactory.jinit_0 (this)
  (JR.superInit "GDAnimationBehaviorBaseFactory" 0 this)
  this)

    
(defun GDSliderAnimationBehaviorFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDSliderAnimationBehaviorFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_create_0) (defgeneric jm_create_0 (this)))
(defmethod jm_create_0 ((this GDSliderAnimationBehaviorFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (GDSliderAnimationBehavior.jnew_0)))))
(JR.inheritStatics "GDSliderAnimationBehaviorFactory" "GDAnimationBehaviorBaseFactory")


(JR.classPackage "GDSliderAnimationBehaviorFactory" "org.allbinary.game.layer.form")

