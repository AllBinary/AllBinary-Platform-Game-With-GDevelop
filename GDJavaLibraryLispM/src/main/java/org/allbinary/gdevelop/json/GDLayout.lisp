;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDLayout (JObject)
  ((f_logUtil :initform nil)
   (f_name :initform nil)
   (f_basicColor :initform nil)
   (f_title :initform nil)
   (f_standardSortMethod :initform nil)
   (f_stopSoundsOnStartup :initform nil)
   (f_disableInputWhenNotFocused :initform nil)
   (f_objectList :initform nil)
   (f_initialInstanceList :initform nil)
   (f_layerList :initform nil)
   (f_variableList :initform nil)
   (f_behaviorContentList :initform nil)
   (f_eventList :initform nil)))

    
(defun GDLayout.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDLayout)))
    (GDLayout.jinit_1 this _jsonObject)
    this))

(defun GDLayout.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    (setf (slot-value this 'f_objectList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_initialInstanceList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_layerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_variableList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_behaviorContentList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_eventList) (BasicArrayListD.jnew_0))
  (let (_gdProjectStrings _objectFactory _objectJSONArray _size _nextJSONObject _index _initialInstancesJSONArray _variableJSONArray _layersJSONArray _behaviorsJSONArray _eventFactory _eventJSONArray _event _commonStrings)
  (declare (ignorable _gdProjectStrings _objectFactory _objectJSONArray _size _nextJSONObject _index _initialInstancesJSONArray _variableJSONArray _layersJSONArray _behaviorsJSONArray _eventFactory _eventJSONArray _event _commonStrings))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_name) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_NAME)))
        (setf (JR.lexicalField this 'f_basicColor) (jm_createInstanceARGB_5 (BasicColorFactory.jm_getInstance_0) (slot-value (BasicColorUtil.jm_getInstance_0) 'f_ALPHA) (jm_getInt_1 _jsonObject (slot-value _gdProjectStrings 'f_R)) (jm_getInt_1 _jsonObject (slot-value _gdProjectStrings 'f_G_V)) (jm_getInt_1 _jsonObject (slot-value _gdProjectStrings 'f_B)) (JR.lexicalField this 'f_name)))
        (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_TITLE))
            (progn
            (setf (JR.lexicalField this 'f_title) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_TITLE))))
            (progn
            (setf (JR.lexicalField this 'f_title) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
        (setf (JR.lexicalField this 'f_standardSortMethod) (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_STANDARD_SORT_METHOD)))
        (setf (JR.lexicalField this 'f_stopSoundsOnStartup) (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_STOP_SOUNDS_ON_STARTUP)))
        (setf (JR.lexicalField this 'f_disableInputWhenNotFocused) (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_DISABLE_INPUT_WHEN_NOT_FOCUSED)))
        (setf _objectFactory (GDObjectFactory.jm_getInstance_0))
        (setf _objectJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_OBJECTS)))
        (setf _size (jm_length_0 _objectJSONArray))
        (setf _nextJSONObject nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _nextJSONObject (jm_getJSONObject_1 _objectJSONArray _index))
            (jm_add_1 (JR.lexicalField this 'f_objectList) (jm_create_1 _objectFactory _nextJSONObject)))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _initialInstancesJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_INSTANCES)))
        (setf _size (jm_length_0 _initialInstancesJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _nextJSONObject (jm_getJSONObject_1 _initialInstancesJSONArray _index))
            (jm_add_1 (JR.lexicalField this 'f_initialInstanceList) (GDInitialInstance.jnew_1 _nextJSONObject)))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _variableJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_VARIABLES)))
        (setf _size (jm_length_0 _variableJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_variableList) (GDVariable.jnew_1 (jm_getJSONObject_1 _variableJSONArray _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _layersJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_LAYERS)))
        (setf _size (jm_length_0 _layersJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _nextJSONObject (jm_getJSONObject_1 _layersJSONArray _index))
            (jm_add_1 (JR.lexicalField this 'f_layerList) (GDLayer.jnew_1 _nextJSONObject)))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _behaviorsJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_BEHAVIORS_SHARED_DATA)))
        (setf _size (jm_length_0 _behaviorsJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _nextJSONObject (jm_getJSONObject_1 _behaviorsJSONArray _index))
            (jm_add_1 (JR.lexicalField this 'f_behaviorContentList) (GDBehavior.jnew_1 _nextJSONObject)))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _eventFactory (GDEventFactory.jm_getInstance_0))
        (setf _eventJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_EVENTS)))
        (setf _size (jm_length_0 _eventJSONArray))
        (setf _event nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _event (jm_create_1 _eventFactory (jm_getJSONObject_1 _eventJSONArray _index)))
            (if (not (eq _event (GDEvent.jstatic_NULL_GDEVENT)))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_eventList) _event))
                (progn
                (setf _commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_CONSTRUCTOR) (JR.newException "Exception")))))
                (setf _index (JR.i32 (+ _index 1))))))))
  this)


(JR.classPackage "GDLayout" "org.allbinary.gdevelop.json")

