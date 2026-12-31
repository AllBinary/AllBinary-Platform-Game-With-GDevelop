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

(defclass GDResourceFolder (JObject)
  ((f_logUtil :initform nil)
   (f_name :initform nil)
   (f_resourceList :initform nil)))

(defvar GDResourceFolder.jcell_RESOURCES :jnone)
(defun GDResourceFolder.jstatic_RESOURCES ()
  (when (eq GDResourceFolder.jcell_RESOURCES :jnone) (setf GDResourceFolder.jcell_RESOURCES "Resources: "))
  GDResourceFolder.jcell_RESOURCES)
(defun (setf GDResourceFolder.jstatic_RESOURCES) (value) (setf GDResourceFolder.jcell_RESOURCES value))

    
(defun GDResourceFolder.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDResourceFolder)))
    (GDResourceFolder.jinit_1 this _jsonObject)
    this))

(defun GDResourceFolder.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_resourceList) (BasicArrayListD.jnew_0))
  (let (_gdProjectStrings _jsonArray _size _nextJSONObject _index _commonStrings)
  (declare (ignorable _gdProjectStrings _jsonArray _size _nextJSONObject _index _commonStrings))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_name) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_NAME)))
        (setf _jsonArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_RESOURCES)))
        (setf _size (jm_length_0 _jsonArray))
        (setf _nextJSONObject nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _nextJSONObject (jm_getJSONObject_1 _jsonArray _index))
            (jm_add_1 (JR.lexicalField this 'f_resourceList) (jm_getString_1 _nextJSONObject (slot-value _gdProjectStrings 'f_NAME))))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (GDResourceFolder.jstatic_RESOURCES) (JR.str (jm_size_0 (JR.lexicalField this 'f_resourceList)))) this (slot-value _commonStrings 'f_CONSTRUCTOR))))
  this)


(JR.classPackage "GDResourceFolder" "org.allbinary.gdevelop.json")

