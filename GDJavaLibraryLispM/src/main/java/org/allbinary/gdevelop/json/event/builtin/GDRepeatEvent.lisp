;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json.event.builtin

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDRepeatEvent (GDStandardEvent)
  ((f_repeatNumberExpression :initform nil)
   (f_repeatNumberExpressionSelected :initform nil)))

    
(defun GDRepeatEvent.jnew_2 (_type _jsonObject)
  (declare (ignorable _type _jsonObject))
  (let ((this (make-instance 'GDRepeatEvent)))
    (GDRepeatEvent.jinit_2 this _type _jsonObject)
    this))

(defun GDRepeatEvent.jinit_2 (this _type _jsonObject)
  (declare (ignorable this _type _jsonObject))
  (let (_gdProjectStrings)
  (declare (ignorable _gdProjectStrings))
    (block jreturn
        (progn (JR.superInit "GDStandardEvent" 2 this _type _jsonObject)
    
    (setf (slot-value this 'f_repeatNumberExpressionSelected) nil) nil)
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_repeatNumberExpression) (GDExpression.jnew_1 (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_REPEAT_EXPRESSION))))))
  this)
(JR.inheritStatics "GDRepeatEvent" "GDStandardEvent")


(JR.classPackage "GDRepeatEvent" "org.allbinary.gdevelop.json.event.builtin")

