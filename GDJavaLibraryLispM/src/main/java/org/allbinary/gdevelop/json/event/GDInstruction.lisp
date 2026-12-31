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

(defclass GDInstruction (JObject)
  ((f_typeValue :initform nil)
   (f_parametersExpressionList :initform nil)))

    
(defun GDInstruction.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDInstruction)))
    (GDInstruction.jinit_1 this _jsonObject)
    this))

(defun GDInstruction.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    
    (setf (slot-value this 'f_parametersExpressionList) (BasicArrayListD.jnew_0))
  (let (_gdProjectStrings _typeJSONObject _expressionJSONArray _size _index)
  (declare (ignorable _gdProjectStrings _typeJSONObject _expressionJSONArray _size _index))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf _typeJSONObject (jm_getJSONObject_1 _jsonObject (slot-value _gdProjectStrings 'f_TYPE)))
        (setf (JR.lexicalField this 'f_typeValue) (jm_getString_1 _typeJSONObject (slot-value _gdProjectStrings 'f_VALUE)))
        (setf _expressionJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_PARAMETERS)))
        (setf _size (jm_length_0 _expressionJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_parametersExpressionList) (GDExpression.jnew_1 (jm_getString_1 _expressionJSONArray _index))))
                (setf _index (JR.i32 (+ _index 1))))))))
  this)


(JR.classPackage "GDInstruction" "org.allbinary.gdevelop.json.event")

