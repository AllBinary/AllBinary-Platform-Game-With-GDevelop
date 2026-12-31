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

(defclass GDExternalLayout (JObject)
  ((f_name :initform nil)
   (f_initialInstanceList :initform nil)
   (f_associatedLayout :initform nil)))

    
(defun GDExternalLayout.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDExternalLayout)))
    (GDExternalLayout.jinit_1 this _jsonObject)
    this))

(defun GDExternalLayout.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    
    (setf (slot-value this 'f_initialInstanceList) (BasicArrayListD.jnew_0))
    
  (let (_gdProjectStrings _initialInstancesJSONArray _size _nextJSONObject _index)
  (declare (ignorable _gdProjectStrings _initialInstancesJSONArray _size _nextJSONObject _index))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_name) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_NAME)))
        (setf _initialInstancesJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_INSTANCES)))
        (setf _size (jm_length_0 _initialInstancesJSONArray))
        (setf _nextJSONObject nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _nextJSONObject (jm_getJSONObject_1 _initialInstancesJSONArray _index))
            (jm_add_1 (JR.lexicalField this 'f_initialInstanceList) (GDInitialInstance.jnew_1 _nextJSONObject)))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf (JR.lexicalField this 'f_associatedLayout) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_ASSOCIATED_LAYOUT)))))
  this)


(JR.classPackage "GDExternalLayout" "org.allbinary.gdevelop.json")

