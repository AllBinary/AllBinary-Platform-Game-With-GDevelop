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

(defclass GDBehavior (JObject)
  ((f_name :initform nil)
   (f_type :initform nil)
   (f_jsonObject :initform nil)))

    
(defun GDBehavior.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDBehavior)))
    (GDBehavior.jinit_1 this _jsonObject)
    this))

(defun GDBehavior.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    
    
    
  (let (_gdProjectStrings)
  (declare (ignorable _gdProjectStrings))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_type) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_TYPE)))
        (setf (JR.lexicalField this 'f_name) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_NAME)))
        (setf (JR.lexicalField this 'f_jsonObject) _jsonObject)))
  this)


(JR.classPackage "GDBehavior" "org.allbinary.gdevelop.json")

