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

(defclass BaseOffsetBehavior (JObject)
  ())

(defvar BaseOffsetBehavior.jcell_instance :jnone)
(defun BaseOffsetBehavior.jstatic_instance ()
  (when (eq BaseOffsetBehavior.jcell_instance :jnone) (setf BaseOffsetBehavior.jcell_instance (BaseOffsetBehavior.jnew_0)))
  BaseOffsetBehavior.jcell_instance)
(defun (setf BaseOffsetBehavior.jstatic_instance) (value) (setf BaseOffsetBehavior.jcell_instance value))

(defun BaseOffsetBehavior.jnew_0 ()
  (let ((this (make-instance 'BaseOffsetBehavior)))
    (BaseOffsetBehavior.jinit_0 this)
    this))

(defun BaseOffsetBehavior.jinit_0 (this)
  this)

    
(defun BaseOffsetBehavior.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (BaseOffsetBehavior.jstatic_instance)))))

    
(unless (fboundp 'jm_PointX_1) (defgeneric jm_PointX_1 (this p1)))
(defmethod jm_PointX_1 ((this BaseOffsetBehavior) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_PointY_1) (defgeneric jm_PointY_1 (this p1)))
(defmethod jm_PointY_1 ((this BaseOffsetBehavior) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (return-from jreturn 0))))


(JR.classPackage "BaseOffsetBehavior" "org.allbinary.game.layout")

