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

(defclass GDTextInputAnimationBehaviorFactory (GDAnimationBehaviorBaseFactory)
  ())

(defvar GDTextInputAnimationBehaviorFactory.jcell_instance :jnone)
(defun GDTextInputAnimationBehaviorFactory.jstatic_instance ()
  (when (eq GDTextInputAnimationBehaviorFactory.jcell_instance :jnone) (setf GDTextInputAnimationBehaviorFactory.jcell_instance (GDTextInputAnimationBehaviorFactory.jnew_0)))
  GDTextInputAnimationBehaviorFactory.jcell_instance)
(defun (setf GDTextInputAnimationBehaviorFactory.jstatic_instance) (value) (setf GDTextInputAnimationBehaviorFactory.jcell_instance value))

(defun GDTextInputAnimationBehaviorFactory.jnew_0 ()
  (let ((this (make-instance 'GDTextInputAnimationBehaviorFactory)))
    (GDTextInputAnimationBehaviorFactory.jinit_0 this)
    this))

(defun GDTextInputAnimationBehaviorFactory.jinit_0 (this)
  (JR.superInit "GDAnimationBehaviorBaseFactory" 0 this)
  this)

    
(defun GDTextInputAnimationBehaviorFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDTextInputAnimationBehaviorFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_create_0) (defgeneric jm_create_0 (this)))
(defmethod jm_create_0 ((this GDTextInputAnimationBehaviorFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (GDTextInputAnimationBehavior.jnew_0)))))
(JR.inheritStatics "GDTextInputAnimationBehaviorFactory" "GDAnimationBehaviorBaseFactory")


(JR.classPackage "GDTextInputAnimationBehaviorFactory" "org.allbinary.game.layer.form")

