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

(defclass GDIdeLayout (JObject)
  ((f_editorSettings :initform nil)
   (f_objectsGroups :initform nil)))

    
(defun GDIdeLayout.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDIdeLayout)))
    (GDIdeLayout.jinit_1 this _jsonObject)
    this))

(defun GDIdeLayout.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    
    
  (let (_gdProjectStrings)
  (declare (ignorable _gdProjectStrings))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_editorSettings) (GDEditorSettings.jnew_1 (jm_getJSONObject_1 _jsonObject (slot-value _gdProjectStrings 'f_EDITOR_SETTINGS))))
        (setf (JR.lexicalField this 'f_objectsGroups) (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_OBJECT_GROUPS)))))
  this)


(JR.classPackage "GDIdeLayout" "org.allbinary.gdevelop.json")

