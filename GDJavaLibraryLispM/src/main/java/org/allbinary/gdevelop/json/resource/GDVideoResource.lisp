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

(defclass GDVideoResource (GDResource)
  ())

    
(defun GDVideoResource.jnew_2 (_kind _jsonObject)
  (declare (ignorable _kind _jsonObject))
  (let ((this (make-instance 'GDVideoResource)))
    (GDVideoResource.jinit_2 this _kind _jsonObject)
    this))

(defun GDVideoResource.jinit_2 (this _kind _jsonObject)
  (declare (ignorable this _kind _jsonObject))
  (let ()
    (block jreturn
        (progn (JR.superInit "GDResource" 2 this _kind _jsonObject) nil)))
  this)
(JR.inheritStatics "GDVideoResource" "GDResource")


(JR.classPackage "GDVideoResource" "org.allbinary.gdevelop.json.resource")

