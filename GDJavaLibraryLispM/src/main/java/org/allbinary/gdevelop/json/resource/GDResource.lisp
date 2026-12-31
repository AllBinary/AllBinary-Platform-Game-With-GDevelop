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

(defclass GDResource (JObject)
  ((f_kind :initform nil)
   (f_name :initform nil)
   (f_metadata :initform nil)
   (f_originName :initform nil)
   (f_originIdentifier :initform nil)
   (f_userAdded :initform nil)
   (f_fileAsString :initform nil)))

    
(defun GDResource.jnew_2 (_kind _jsonObject)
  (declare (ignorable _kind _jsonObject))
  (let ((this (make-instance 'GDResource)))
    (GDResource.jinit_2 this _kind _jsonObject)
    this))

(defun GDResource.jinit_2 (this _kind _jsonObject)
  (declare (ignorable this _kind _jsonObject))
    
    
    
    
    
    
    
  (let (_gdProjectStrings _originJSONObject)
  (declare (ignorable _gdProjectStrings _originJSONObject))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_kind) _kind)
        (setf (JR.lexicalField this 'f_name) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_NAME)))
        (setf (JR.lexicalField this 'f_metadata) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_METADATA)))
        (setf (JR.lexicalField this 'f_userAdded) (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_USER_ADDED)))
        (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_ORIGIN))
            (progn
            (setf _originJSONObject (jm_getJSONObject_1 _jsonObject (slot-value _gdProjectStrings 'f_ORIGIN)))
            (setf (JR.lexicalField this 'f_originName) (jm_getString_1 _originJSONObject (slot-value _gdProjectStrings 'f_NAME)))
            (setf (JR.lexicalField this 'f_originIdentifier) (jm_getString_1 _originJSONObject (slot-value _gdProjectStrings 'f_IDENTIFIER))))
            (progn
            (setf (JR.lexicalField this 'f_originName) (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING))
            (setf (JR.lexicalField this 'f_originIdentifier) (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING))))
        (setf (JR.lexicalField this 'f_fileAsString) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_FILE)))))
  this)


(JR.classPackage "GDResource" "org.allbinary.gdevelop.json.resource")

