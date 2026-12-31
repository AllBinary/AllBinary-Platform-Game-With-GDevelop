;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json.event

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDEvent (JObject)
  ((f_type :initform nil)))

(defvar GDEvent.jcell_NULL_GDEVENT :jnone)
(defun GDEvent.jstatic_NULL_GDEVENT ()
  (when (eq GDEvent.jcell_NULL_GDEVENT :jnone) (setf GDEvent.jcell_NULL_GDEVENT (GDEvent.jnew_2 (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING) (JSONObject.jstatic_NULL_JSONOBJECT))))
  GDEvent.jcell_NULL_GDEVENT)
(defun (setf GDEvent.jstatic_NULL_GDEVENT) (value) (setf GDEvent.jcell_NULL_GDEVENT value))

    
(defun GDEvent.jnew_2 (_type _jsonObject)
  (declare (ignorable _type _jsonObject))
  (let ((this (make-instance 'GDEvent)))
    (GDEvent.jinit_2 this _type _jsonObject)
    this))

(defun GDEvent.jinit_2 (this _type _jsonObject)
  (declare (ignorable this _type _jsonObject))
    
  (let (_gdProjectStrings)
  (declare (ignorable _gdProjectStrings))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_type) _type)))
  this)


(JR.classPackage "GDEvent" "org.allbinary.gdevelop.json.event")

