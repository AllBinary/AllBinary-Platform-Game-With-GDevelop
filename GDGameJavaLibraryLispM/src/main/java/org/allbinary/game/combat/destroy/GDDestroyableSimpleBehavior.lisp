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
;;;; package org.allbinary.game.combat.destroy

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDDestroyableSimpleBehavior (DestroyableSimpleBehavior)
  ((f_logUtil :initform nil)))

    
(defun GDDestroyableSimpleBehavior.jnew_1 (_ownerLayer)
  (declare (ignorable _ownerLayer))
  (let ((this (make-instance 'GDDestroyableSimpleBehavior)))
    (GDDestroyableSimpleBehavior.jinit_1 this _ownerLayer)
    this))

(defun GDDestroyableSimpleBehavior.jinit_1 (this _ownerLayer)
  (declare (ignorable this _ownerLayer))
  (let ()
    (block jreturn
        (progn (JR.superInit "DestroyableSimpleBehavior" 1 this _ownerLayer)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_setDestroyed_1) (defgeneric jm_setDestroyed_1 (this p1)))
(defmethod jm_setDestroyed_1 ((this GDDestroyableSimpleBehavior) _destroyed)
  (declare (ignorable this _destroyed))
  (let ()
    (block jreturn
        (JR.superCall (quote DestroyableSimpleBehavior) (function jm_setDestroyed_1) this _destroyed))))
(JR.inheritStatics "GDDestroyableSimpleBehavior" "DestroyableSimpleBehavior")


(JR.classPackage "GDDestroyableSimpleBehavior" "org.allbinary.game.combat.destroy")

