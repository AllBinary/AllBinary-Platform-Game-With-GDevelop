;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.extensions.builtin.metadata

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDExtraInformation (JObject)
  ((f_type :initform nil)))

(defun GDExtraInformation.jnew_0 ()
  (let ((this (make-instance 'GDExtraInformation)))
    (GDExtraInformation.jinit_0 this)
    this))

(defun GDExtraInformation.jinit_0 (this)
    (setf (slot-value this 'f_type) (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING))
  this)

    
(unless (fboundp 'jm_setManipulatedType_1) (defgeneric jm_setManipulatedType_1 (this p1)))
(defmethod jm_setManipulatedType_1 ((this GDExtraInformation) _type)
  (declare (ignorable this _type))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_type) _type))))


(JR.classPackage "GDExtraInformation" "org.allbinary.gdevelop.extensions.builtin.metadata")

