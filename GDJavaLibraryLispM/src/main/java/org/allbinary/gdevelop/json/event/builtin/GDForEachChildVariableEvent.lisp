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

(defclass GDForEachChildVariableEvent (GDStandardEvent)
  ((f_valueIteratorVariableName :initform nil)
   (f_keyIteratorVariableName :initform nil)
   (f_iterableVariableName :initform nil)))

    
(defun GDForEachChildVariableEvent.jnew_2 (_type _jsonObject)
  (declare (ignorable _type _jsonObject))
  (let ((this (make-instance 'GDForEachChildVariableEvent)))
    (GDForEachChildVariableEvent.jinit_2 this _type _jsonObject)
    this))

(defun GDForEachChildVariableEvent.jinit_2 (this _type _jsonObject)
  (declare (ignorable this _type _jsonObject))
  (let (_gdProjectStrings)
  (declare (ignorable _gdProjectStrings))
    (block jreturn
        (progn (JR.superInit "GDStandardEvent" 2 this _type _jsonObject)
    
    
     nil)
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_valueIteratorVariableName) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_VALUE_ITERATOR_VARIABLE_NAME)))
        (setf (JR.lexicalField this 'f_keyIteratorVariableName) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_KEY_ITERATOR_VARIABLE_NAME)))
        (setf (JR.lexicalField this 'f_iterableVariableName) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_ITERABLE_VARIABLE_NAME)))))
  this)
(JR.inheritStatics "GDForEachChildVariableEvent" "GDStandardEvent")


(JR.classPackage "GDForEachChildVariableEvent" "org.allbinary.gdevelop.json.event.builtin")

