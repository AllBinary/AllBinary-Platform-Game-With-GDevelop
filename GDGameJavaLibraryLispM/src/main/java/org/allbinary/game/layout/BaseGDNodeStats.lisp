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
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BaseGDNodeStats (JObject)
  ())

(defun BaseGDNodeStats.jnew_0 ()
  (let ((this (make-instance 'BaseGDNodeStats)))
    (BaseGDNodeStats.jinit_0 this)
    this))

(defun BaseGDNodeStats.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this BaseGDNodeStats))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_push_2) (defgeneric jm_push_2 (this p1 p2)))
(defmethod jm_push_2 ((this BaseGDNodeStats) _index _name)
  (declare (ignorable this _index _name))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_log_2) (defgeneric jm_log_2 (this p1 p2)))
(defmethod jm_log_2 ((this BaseGDNodeStats) _stringBuilder _anyType)
  (declare (ignorable this _stringBuilder _anyType))
  (let ()
    (block jreturn nil)))


(JR.classPackage "BaseGDNodeStats" "org.allbinary.game.layout")

