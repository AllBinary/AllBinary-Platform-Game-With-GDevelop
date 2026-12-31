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
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OffsetBehavior (BaseOffsetBehavior)
  ())

(defvar OffsetBehavior.jcell_instance :jnone)
(defun OffsetBehavior.jstatic_instance ()
  (when (eq OffsetBehavior.jcell_instance :jnone) (setf OffsetBehavior.jcell_instance (OffsetBehavior.jnew_0)))
  OffsetBehavior.jcell_instance)
(defun (setf OffsetBehavior.jstatic_instance) (value) (setf OffsetBehavior.jcell_instance value))

(defun OffsetBehavior.jnew_0 ()
  (let ((this (make-instance 'OffsetBehavior)))
    (OffsetBehavior.jinit_0 this)
    this))

(defun OffsetBehavior.jinit_0 (this)
  (JR.superInit "BaseOffsetBehavior" 0 this)
  this)

    
(defun OffsetBehavior.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (OffsetBehavior.jstatic_instance)))))

    
(unless (fboundp 'jm_PointX_1) (defgeneric jm_PointX_1 (this p1)))
(defmethod jm_PointX_1 ((this OffsetBehavior) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (return-from jreturn _value))))

    
(unless (fboundp 'jm_PointY_1) (defgeneric jm_PointY_1 (this p1)))
(defmethod jm_PointY_1 ((this OffsetBehavior) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (return-from jreturn _value))))
(JR.inheritStatics "OffsetBehavior" "BaseOffsetBehavior")


(JR.classPackage "OffsetBehavior" "org.allbinary.game.layout")

