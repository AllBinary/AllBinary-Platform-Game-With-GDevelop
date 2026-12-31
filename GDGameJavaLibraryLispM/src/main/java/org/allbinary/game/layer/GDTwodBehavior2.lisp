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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDTwodBehavior2 (GDTwodBehavior)
  ((f_rotationRemainder :initform 0.0f0)))

    
(defun GDTwodBehavior2.jnew_1 (_animationBehavior)
  (declare (ignorable _animationBehavior))
  (let ((this (make-instance 'GDTwodBehavior2)))
    (GDTwodBehavior2.jinit_1 this _animationBehavior)
    this))

(defun GDTwodBehavior2.jinit_1 (this _animationBehavior)
  (declare (ignorable this _animationBehavior))
  (let ()
    (block jreturn
        (progn (JR.superInit "GDTwodBehavior" 1 this _animationBehavior)
     nil)))
  this)
(JR.inheritStatics "GDTwodBehavior2" "GDTwodBehavior")


(JR.classPackage "GDTwodBehavior2" "org.allbinary.game.layer")

