;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDEffect (JObject)
  ((f_name :initform nil)
   (f_effectType :initform nil)
   (f_doubleParameterMap :initform nil)
   (f_stringParameterMap :initform nil)
   (f_booleanParameterMap :initform nil)))

    
(defun GDEffect.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDEffect)))
    (GDEffect.jinit_1 this _jsonObject)
    this))

(defun GDEffect.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    
    
    (setf (slot-value this 'f_doubleParameterMap) (ABHashMap.jnew_0))
    (setf (slot-value this 'f_stringParameterMap) (ABHashMap.jnew_0))
    (setf (slot-value this 'f_booleanParameterMap) (ABHashMap.jnew_0))
  (let (_gdProjectStrings)
  (declare (ignorable _gdProjectStrings))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_name) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_NAME)))
        (setf (JR.lexicalField this 'f_effectType) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_EFFECT_TYPE)))))
  this)


(JR.classPackage "GDEffect" "org.allbinary.gdevelop.json")

