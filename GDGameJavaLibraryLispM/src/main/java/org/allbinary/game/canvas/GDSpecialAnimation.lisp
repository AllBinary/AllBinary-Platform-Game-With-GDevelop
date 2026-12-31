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
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDSpecialAnimation (SpecialAnimation)
  ())

    
(defun GDSpecialAnimation.jnew_0 ()
  (let ((this (make-instance 'GDSpecialAnimation)))
    (GDSpecialAnimation.jinit_0 this)
    this))

(defun GDSpecialAnimation.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_getGlobals_0) (defgeneric jm_getGlobals_0 (this)))
(defmethod jm_getGlobals_0 ((this GDSpecialAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "GDSpecialAnimation" "SpecialAnimation")


(JR.classPackage "GDSpecialAnimation" "org.allbinary.game.canvas")

