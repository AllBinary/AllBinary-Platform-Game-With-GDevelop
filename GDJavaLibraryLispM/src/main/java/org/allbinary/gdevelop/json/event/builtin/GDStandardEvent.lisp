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

(defclass GDStandardEvent (GDEvent)
  ((f_conditionList :initform nil)
   (f_actionList :initform nil)
   (f_eventList :initform nil)))

    
(defun GDStandardEvent.jnew_2 (_type _jsonObject)
  (declare (ignorable _type _jsonObject))
  (let ((this (make-instance 'GDStandardEvent)))
    (GDStandardEvent.jinit_2 this _type _jsonObject)
    this))

(defun GDStandardEvent.jinit_2 (this _type _jsonObject)
  (declare (ignorable this _type _jsonObject))
  (let (_gdProjectStrings _eventFactory _conditionJSONArray _size _nextJSONObject _index _actionJSONArray _eventJSONArray)
  (declare (ignorable _gdProjectStrings _eventFactory _conditionJSONArray _size _nextJSONObject _index _actionJSONArray _eventJSONArray))
    (block jreturn
        (progn (JR.superInit "GDEvent" 2 this _type _jsonObject)
    (setf (slot-value this 'f_conditionList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_actionList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_eventList) (BasicArrayListD.jnew_0)) nil)
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf _eventFactory (GDEventFactory.jm_getInstance_0))
        (setf _conditionJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_CONDITIIONS)))
        (setf _size (jm_length_0 _conditionJSONArray))
        (setf _nextJSONObject nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _nextJSONObject (jm_getJSONObject_1 _conditionJSONArray _index))
            (jm_add_1 (JR.lexicalField this 'f_conditionList) (GDInstruction.jnew_1 _nextJSONObject)))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _actionJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_ACTIONS)))
        (setf _size (jm_length_0 _actionJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _nextJSONObject (jm_getJSONObject_1 _actionJSONArray _index))
            (jm_add_1 (JR.lexicalField this 'f_actionList) (GDInstruction.jnew_1 _nextJSONObject)))
                (setf _index (JR.i32 (+ _index 1))))))
        (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_EVENTS))
            (progn
            (setf _eventJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_EVENTS)))
            (setf _size (jm_length_0 _eventJSONArray))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _nextJSONObject (jm_getJSONObject_1 _eventJSONArray _index))
                (jm_add_1 (JR.lexicalField this 'f_eventList) (jm_create_1 _eventFactory _nextJSONObject)))
                    (setf _index (JR.i32 (+ _index 1))))))))))
  this)
(JR.inheritStatics "GDStandardEvent" "GDEvent")


(JR.classPackage "GDStandardEvent" "org.allbinary.gdevelop.json.event.builtin")

