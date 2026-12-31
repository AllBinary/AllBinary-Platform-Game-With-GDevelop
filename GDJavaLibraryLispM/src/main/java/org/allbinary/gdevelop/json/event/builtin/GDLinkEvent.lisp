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

(defclass GDLinkEvent (GDEvent)
  ((f_logUtil :initform nil)
   (f_target :initform nil)
   (f_includeConfig :initform 0)
   (f_eventsGroupName :initform nil)
   (f_includeStart :initform 0)
   (f_includeEnd :initform 0)
   (f_linkWasInvalid :initform nil)))

    
(defun GDLinkEvent.jnew_2 (_type _jsonObject)
  (declare (ignorable _type _jsonObject))
  (let ((this (make-instance 'GDLinkEvent)))
    (GDLinkEvent.jinit_2 this _type _jsonObject)
    this))

(defun GDLinkEvent.jinit_2 (this _type _jsonObject)
  (declare (ignorable this _type _jsonObject))
  (let (_gdProjectStrings _includeConfigFactory _includeJSONObject _commonStrings)
  (declare (ignorable _gdProjectStrings _includeConfigFactory _includeJSONObject _commonStrings))
    (block jreturn
        (progn (JR.superInit "GDEvent" 2 this _type _jsonObject)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
     nil)
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf _includeConfigFactory (GDIncludeConfigFactory.jm_getInstance_0))
        (setf _includeJSONObject (jm_getJSONObject_1 _jsonObject (slot-value _gdProjectStrings 'f_INCLUDE)))
        (setf (JR.lexicalField this 'f_includeConfig) (jm_getInt_1 _includeJSONObject (slot-value _gdProjectStrings 'f_INCLUDE_CONFIG)))
        (setf (JR.lexicalField this 'f_target) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_TARGET)))
        (if (= (JR.lexicalField this 'f_includeConfig) (slot-value _includeConfigFactory 'f_INCLUDE_ALL))
            (progn
            (setf (JR.lexicalField this 'f_eventsGroupName) (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING)))
            (if (= (JR.lexicalField this 'f_includeConfig) (slot-value _includeConfigFactory 'f_INCLUDE_EVENTS_GROUP))
            (progn
            (setf (JR.lexicalField this 'f_eventsGroupName) (jm_getString_1 _includeJSONObject (slot-value _gdProjectStrings 'f_EVENTS_GROUP))))
            (progn
            (setf (JR.lexicalField this 'f_eventsGroupName) (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_CONSTRUCTOR) (JR.newException "Exception")))))
        (setf (JR.lexicalField this 'f_includeStart) 0)
        (setf (JR.lexicalField this 'f_includeEnd) 0)
        (setf (JR.lexicalField this 'f_linkWasInvalid) nil)))
  this)
(JR.inheritStatics "GDLinkEvent" "GDEvent")


(JR.classPackage "GDLinkEvent" "org.allbinary.gdevelop.json.event.builtin")

