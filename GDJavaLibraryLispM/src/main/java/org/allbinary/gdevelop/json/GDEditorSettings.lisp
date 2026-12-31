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

(defclass GDEditorSettings (JObject)
  ())

    
(defun GDEditorSettings.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDEditorSettings)))
    (GDEditorSettings.jinit_1 this _jsonObject)
    this))

(defun GDEditorSettings.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
  (let ()
    (block jreturn nil))
  this)


(JR.classPackage "GDEditorSettings" "org.allbinary.gdevelop.json")

