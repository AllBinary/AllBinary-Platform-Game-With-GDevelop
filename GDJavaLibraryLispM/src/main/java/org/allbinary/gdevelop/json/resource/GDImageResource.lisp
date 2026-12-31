;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDImageResource (GDResource)
  ((f_smooth :initform nil)))

    
(defun GDImageResource.jnew_2 (_kind _jsonObject)
  (declare (ignorable _kind _jsonObject))
  (let ((this (make-instance 'GDImageResource)))
    (GDImageResource.jinit_2 this _kind _jsonObject)
    this))

(defun GDImageResource.jinit_2 (this _kind _jsonObject)
  (declare (ignorable this _kind _jsonObject))
  (let (_gdProjectStrings)
  (declare (ignorable _gdProjectStrings))
    (block jreturn
        (progn (JR.superInit "GDResource" 2 this _kind _jsonObject)
     nil)
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_smooth) (jm_optBoolean_2 _jsonObject (slot-value _gdProjectStrings 'f_SMOOTHED) nil))))
  this)
(JR.inheritStatics "GDImageResource" "GDResource")


(JR.classPackage "GDImageResource" "org.allbinary.gdevelop.json.resource")

