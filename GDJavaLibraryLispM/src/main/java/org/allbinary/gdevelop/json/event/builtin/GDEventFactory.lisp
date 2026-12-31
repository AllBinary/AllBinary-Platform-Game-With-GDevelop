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

(defclass GDEventFactory (JObject)
  ())

(defvar GDEventFactory.jcell_instance :jnone)
(defun GDEventFactory.jstatic_instance ()
  (when (eq GDEventFactory.jcell_instance :jnone) (setf GDEventFactory.jcell_instance (GDEventFactory.jnew_0)))
  GDEventFactory.jcell_instance)
(defun (setf GDEventFactory.jstatic_instance) (value) (setf GDEventFactory.jcell_instance value))

(defun GDEventFactory.jnew_0 ()
  (let ((this (make-instance 'GDEventFactory)))
    (GDEventFactory.jinit_0 this)
    this))

(defun GDEventFactory.jinit_0 (this)
  this)

    
(defun GDEventFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDEventFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_create_1) (defgeneric jm_create_1 (this p1)))
(defmethod jm_create_1 ((this GDEventFactory) _jsonObject)
  (declare (ignorable this _jsonObject))
  (let (_gdProjectStrings _eventTypeFactory _type)
  (declare (ignorable _gdProjectStrings _eventTypeFactory _type))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf _eventTypeFactory (GDEventTypeFactory.jm_getInstance_0))
        (setf _type (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_TYPE)))
        (if (equal "BuiltinCommonInstructions::JsCode" _type)
            (progn
            (return-from jreturn (GDEvent.jnew_2 _type _jsonObject))))
        (setf _type (jm_get_1 _eventTypeFactory _type))
        (if (eq _type (slot-value _eventTypeFactory 'f_COMMENT))
            (progn
            (return-from jreturn (GDCommentEvent.jnew_2 _type _jsonObject)))
            (if (eq _type (slot-value _eventTypeFactory 'f_FOR_EACH))
            (progn
            (return-from jreturn (GDForEachEvent.jnew_2 _type _jsonObject)))
            (if (eq _type (slot-value _eventTypeFactory 'f_FOR_EACH_CHILD))
            (progn
            (return-from jreturn (GDForEachChildVariableEvent.jnew_2 _type _jsonObject)))
            (if (eq _type (slot-value _eventTypeFactory 'f_GROUP))
            (progn
            (return-from jreturn (GDGroupEvent.jnew_2 _type _jsonObject)))
            (if (eq _type (slot-value _eventTypeFactory 'f_LINK))
            (progn
            (return-from jreturn (GDLinkEvent.jnew_2 _type _jsonObject)))
            (if (eq _type (slot-value _eventTypeFactory 'f_REPEAT))
            (progn
            (return-from jreturn (GDRepeatEvent.jnew_2 _type _jsonObject)))
            (if (eq _type (slot-value _eventTypeFactory 'f_STANDARD))
            (progn
            (return-from jreturn (GDStandardEvent.jnew_2 _type _jsonObject)))
            (if (eq _type (slot-value _eventTypeFactory 'f_WHILE))
            (progn
            (return-from jreturn (GDWhileEvent.jnew_2 _type _jsonObject)))))))))))
        (return-from jreturn (GDEvent.jstatic_NULL_GDEVENT)))))


(JR.classPackage "GDEventFactory" "org.allbinary.gdevelop.json.event.builtin")

