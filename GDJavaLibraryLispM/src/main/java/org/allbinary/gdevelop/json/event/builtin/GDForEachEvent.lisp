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

(defclass GDForEachEvent (GDStandardEvent)
  ((f_objectsToPickExpression :initform nil)
   (f_objectsToPickSelected :initform nil)))

    
(defun GDForEachEvent.jnew_2 (_type _jsonObject)
  (declare (ignorable _type _jsonObject))
  (let ((this (make-instance 'GDForEachEvent)))
    (GDForEachEvent.jinit_2 this _type _jsonObject)
    this))

(defun GDForEachEvent.jinit_2 (this _type _jsonObject)
  (declare (ignorable this _type _jsonObject))
  (let ()
    (block jreturn
        (progn (JR.superInit "GDStandardEvent" 2 this _type _jsonObject)
    
     nil)
        (setf (JR.lexicalField this 'f_objectsToPickExpression) (GDExpression.jnew_1 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf (JR.lexicalField this 'f_objectsToPickSelected) nil)))
  this)
(JR.inheritStatics "GDForEachEvent" "GDStandardEvent")


(JR.classPackage "GDForEachEvent" "org.allbinary.gdevelop.json.event.builtin")

