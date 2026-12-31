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

(defclass GDWhileEvent (GDStandardEvent)
  ((f_whileConditionInstructionList :initform nil)
   (f_infiniteLoopWarning :initform nil)
   (f_justCreatedByTheUser :initform nil)))

    
(defun GDWhileEvent.jnew_2 (_type _jsonObject)
  (declare (ignorable _type _jsonObject))
  (let ((this (make-instance 'GDWhileEvent)))
    (GDWhileEvent.jinit_2 this _type _jsonObject)
    this))

(defun GDWhileEvent.jinit_2 (this _type _jsonObject)
  (declare (ignorable this _type _jsonObject))
  (let (_gdProjectStrings _whileConditionJSONArray _size _nextJSONObject _index)
  (declare (ignorable _gdProjectStrings _whileConditionJSONArray _size _nextJSONObject _index))
    (block jreturn
        (progn (JR.superInit "GDStandardEvent" 2 this _type _jsonObject)
    (setf (slot-value this 'f_whileConditionInstructionList) (BasicArrayListD.jnew_0))
    
     nil)
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_justCreatedByTheUser) nil)
        (setf (JR.lexicalField this 'f_infiniteLoopWarning) (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_INFINITE_LOOP_WARNING)))
        (setf _whileConditionJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_WHILE_CONDITIONS)))
        (setf _size (jm_length_0 _whileConditionJSONArray))
        (setf _nextJSONObject nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _nextJSONObject (jm_getJSONObject_1 _whileConditionJSONArray _index))
            (jm_add_1 (JR.lexicalField this 'f_whileConditionInstructionList) (GDInstruction.jnew_1 _nextJSONObject)))
                (setf _index (JR.i32 (+ _index 1))))))))
  this)
(JR.inheritStatics "GDWhileEvent" "GDStandardEvent")


(JR.classPackage "GDWhileEvent" "org.allbinary.gdevelop.json.event.builtin")

