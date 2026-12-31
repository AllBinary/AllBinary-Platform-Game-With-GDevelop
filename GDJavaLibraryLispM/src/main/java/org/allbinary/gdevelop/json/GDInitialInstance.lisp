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

(defclass GDInitialInstance (JObject)
  ((f_numberPropertiesMap :initform nil)
   (f_stringPropertiesMap :initform nil)
   (f_name :initform nil)
   (f_x :initform 0.0d0)
   (f_y :initform 0.0d0)
   (f_angle :initform 0.0d0)
   (f_zOrder :initform 0)
   (f_layer :initform nil)
   (f_personalizedSize :initform nil)
   (f_width :initform 0.0d0)
   (f_height :initform 0.0d0)
   (f_initialVariableList :initform nil)
   (f_persistentUuid :initform nil)))

    
(defun GDInitialInstance.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDInitialInstance)))
    (GDInitialInstance.jinit_1 this _jsonObject)
    this))

(defun GDInitialInstance.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    (setf (slot-value this 'f_numberPropertiesMap) (ABHashMap.jnew_0))
    (setf (slot-value this 'f_stringPropertiesMap) (ABHashMap.jnew_0))
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_initialVariableList) (BasicArrayListD.jnew_0))
    
  (let (_gdProjectStrings _numberPropertiesJSONArray _size _nextJSONObject _name _valueAsDouble _index _stringPropertiesJSONArray _value _variableJSONArray)
  (declare (ignorable _gdProjectStrings _numberPropertiesJSONArray _size _nextJSONObject _name _valueAsDouble _index _stringPropertiesJSONArray _value _variableJSONArray))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_name) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_NAME)))
        (setf (JR.lexicalField this 'f_x) (jm_getDouble_1 _jsonObject (slot-value _gdProjectStrings 'f_X)))
        (setf (JR.lexicalField this 'f_y) (jm_getDouble_1 _jsonObject (slot-value _gdProjectStrings 'f_Y)))
        (setf (JR.lexicalField this 'f_angle) (jm_getDouble_1 _jsonObject (slot-value _gdProjectStrings 'f_ANGLE)))
        (setf (JR.lexicalField this 'f_zOrder) (jm_getInt_1 _jsonObject (slot-value _gdProjectStrings 'f_Z_ORDER)))
        (setf (JR.lexicalField this 'f_personalizedSize) (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_CUSTOM_SIZE)))
        (setf (JR.lexicalField this 'f_layer) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_LAYER)))
        (setf (JR.lexicalField this 'f_width) (if (or (JR.lexicalField this 'f_personalizedSize) (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_WIDTH))) (jm_getDouble_1 _jsonObject (slot-value _gdProjectStrings 'f_WIDTH)) 0))
        (setf (JR.lexicalField this 'f_height) (if (or (JR.lexicalField this 'f_personalizedSize) (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_HEIGHT))) (jm_getDouble_1 _jsonObject (slot-value _gdProjectStrings 'f_HEIGHT)) 0))
        (setf (JR.lexicalField this 'f_persistentUuid) (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_PERSISTED_UUID)) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_PERSISTED_UUID)) ""))
        (setf _numberPropertiesJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_NUMBER_PROPERTIES)))
        (setf _size (jm_length_0 _numberPropertiesJSONArray))
        (setf _nextJSONObject nil)
        (setf _name nil)
        (setf _valueAsDouble nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _nextJSONObject (jm_getJSONObject_1 _numberPropertiesJSONArray _index))
            (setf _name (jm_getString_1 _nextJSONObject (slot-value _gdProjectStrings 'f_NAME)))
            (setf _valueAsDouble (jm_getDouble_1 _nextJSONObject (slot-value _gdProjectStrings 'f_VALUE)))
            (jm_put_2 (JR.lexicalField this 'f_numberPropertiesMap) _name _valueAsDouble))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _stringPropertiesJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_STRING_PROPERTIES)))
        (setf _size (jm_length_0 _stringPropertiesJSONArray))
        (setf _value nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _nextJSONObject (jm_getJSONObject_1 _stringPropertiesJSONArray _index))
            (setf _name (jm_getString_1 _nextJSONObject (slot-value _gdProjectStrings 'f_NAME)))
            (setf _value (jm_getString_1 _nextJSONObject (slot-value _gdProjectStrings 'f_VALUE)))
            (jm_put_2 (JR.lexicalField this 'f_stringPropertiesMap) _name _value))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _variableJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_INITIAL_VARIABLE)))
        (setf _size (jm_length_0 _variableJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_initialVariableList) (GDVariable.jnew_1 (jm_getJSONObject_1 _variableJSONArray _index))))
                (setf _index (JR.i32 (+ _index 1))))))))
  this)


(JR.classPackage "GDInitialInstance" "org.allbinary.gdevelop.json")

