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

(defclass GDExpression (JObject)
  ((f_plainString :initform nil)))

    
(defun GDExpression.jnew_1 (_plainString)
  (declare (ignorable _plainString))
  (let ((this (make-instance 'GDExpression)))
    (GDExpression.jinit_1 this _plainString)
    this))

(defun GDExpression.jinit_1 (this _plainString)
  (declare (ignorable this _plainString))
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_plainString) _plainString)))
  this)

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this GDExpression))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_plainString)))))


(JR.classPackage "GDExpression" "org.allbinary.gdevelop.json.event")

