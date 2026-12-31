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

(defclass GDGroupEvent (GDEvent)
  ((f_name :initform nil)
   (f_source :initform nil)
   (f_creationTime :initform 0)
   (f_colorR :initform 0)
   (f_colorG :initform 0)
   (f_colorB :initform 0)
   (f_parametersExpressionList :initform nil)
   (f_eventList :initform nil)))

    
(defun GDGroupEvent.jnew_2 (_type _jsonObject)
  (declare (ignorable _type _jsonObject))
  (let ((this (make-instance 'GDGroupEvent)))
    (GDGroupEvent.jinit_2 this _type _jsonObject)
    this))

(defun GDGroupEvent.jinit_2 (this _type _jsonObject)
  (declare (ignorable this _type _jsonObject))
  (let (_gdProjectStrings _eventFactory _expressionJSONArray _size _nextJSONObject _index _eventJSONArray)
  (declare (ignorable _gdProjectStrings _eventFactory _expressionJSONArray _size _nextJSONObject _index _eventJSONArray))
    (block jreturn
        (progn (JR.superInit "GDEvent" 2 this _type _jsonObject)
    
    
    
    
    
    
    (setf (slot-value this 'f_parametersExpressionList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_eventList) (BasicArrayListD.jnew_0)) nil)
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf _eventFactory (GDEventFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_name) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_NAME)))
        (setf (JR.lexicalField this 'f_source) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_SOURCE)))
        (setf (JR.lexicalField this 'f_creationTime) (jm_getInt_1 _jsonObject (slot-value _gdProjectStrings 'f_CREATION_TIME)))
        (setf (JR.lexicalField this 'f_colorR) (jm_getInt_1 _jsonObject (slot-value _gdProjectStrings 'f_COLOR_R)))
        (setf (JR.lexicalField this 'f_colorG) (jm_getInt_1 _jsonObject (slot-value _gdProjectStrings 'f_COLOR_G)))
        (setf (JR.lexicalField this 'f_colorB) (jm_getInt_1 _jsonObject (slot-value _gdProjectStrings 'f_COLOR_B)))
        (setf _expressionJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_PARAMETERS)))
        (setf _size (jm_length_0 _expressionJSONArray))
        (setf _nextJSONObject nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_parametersExpressionList) (GDExpression.jnew_1 (jm_getString_1 _expressionJSONArray _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _eventJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_EVENTS)))
        (setf _size (jm_length_0 _eventJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _nextJSONObject (jm_getJSONObject_1 _eventJSONArray _index))
            (jm_add_1 (JR.lexicalField this 'f_eventList) (jm_create_1 _eventFactory _nextJSONObject)))
                (setf _index (JR.i32 (+ _index 1))))))))
  this)
(JR.inheritStatics "GDGroupEvent" "GDEvent")


(JR.classPackage "GDGroupEvent" "org.allbinary.gdevelop.json.event.builtin")

