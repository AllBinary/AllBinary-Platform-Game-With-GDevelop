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

(defclass GDVariable (JObject)
  ((f_type :initform nil)
   (f_string :initform nil)
   (f_value :initform 0.0d0)
   (f_boolValue :initform nil)
   (f_childVariableMap :initform nil)
   (f_childVariableList :initform nil)))

    
(defun GDVariable.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDVariable)))
    (GDVariable.jinit_1 this _jsonObject)
    this))

(defun GDVariable.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    
    
    
    
    (setf (slot-value this 'f_childVariableMap) (ABHashMap.jnew_0))
    (setf (slot-value this 'f_childVariableList) (BasicArrayListD.jnew_0))
  (let (_gdProjectStrings _typeFactory _string _value _boolValue _variableJSONArray _size _childJSONObject _index)
  (declare (ignorable _gdProjectStrings _typeFactory _string _value _boolValue _variableJSONArray _size _childJSONObject _index))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf _typeFactory (GDTypeFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_type) (jm_get_1 _typeFactory (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_TYPE))))
        (setf _string nil)
        (setf _value 0.0d0)
        (setf _boolValue nil)
        (if (jm_isPrimitive_1 _typeFactory (JR.lexicalField this 'f_type))
            (progn
            (if (eq (JR.lexicalField this 'f_type) (slot-value _typeFactory 'f_STRING))
                (progn
                (setf _string (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_VALUE)))
                (setf _value 0.0d0)
                (setf _boolValue nil))
                (if (eq (JR.lexicalField this 'f_type) (slot-value _typeFactory 'f_NUMBER))
                (progn
                (setf _string (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
                (setf _value (jm_getDouble_1 _jsonObject (slot-value _gdProjectStrings 'f_VALUE)))
                (setf _boolValue nil))
                (if (eq (JR.lexicalField this 'f_type) (slot-value _typeFactory 'f_BOOLEAN))
                (progn
                (setf _string (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
                (setf _value 0.0d0)
                (setf _boolValue (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_VALUE))))
                (progn
                (setf _string (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
                (setf _value 0.0d0)
                (setf _boolValue nil))))))
            (progn
            (setf _string (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (setf _value 0.0d0)
            (setf _boolValue nil)
            (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_CHILDREN))
                (progn
                (setf _variableJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_CHILDREN)))
                (setf _size (jm_length_0 _variableJSONArray))
                (setf _childJSONObject nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (< _index _size) do
                        (block jcontinue
                    (setf _childJSONObject (jm_getJSONObject_1 _variableJSONArray _index))
                    (if (eq (JR.lexicalField this 'f_type) (slot-value _typeFactory 'f_STRUCTURE))
                        (progn
                        (jm_put_2 (JR.lexicalField this 'f_childVariableMap) (jm_getString_1 _childJSONObject (slot-value _gdProjectStrings 'f_NAME)) (GDVariable.jnew_1 _childJSONObject)))
                        (if (eq (JR.lexicalField this 'f_type) (slot-value _typeFactory 'f_ARRAY))
                        (progn
                        (jm_add_1 (JR.lexicalField this 'f_childVariableList) (GDVariable.jnew_1 _childJSONObject))))))
                        (setf _index (JR.i32 (+ _index 1))))))))))
        (setf (JR.lexicalField this 'f_string) _string)
        (setf (JR.lexicalField this 'f_value) _value)
        (setf (JR.lexicalField this 'f_boolValue) _boolValue)))
  this)


(JR.classPackage "GDVariable" "org.allbinary.gdevelop.json")

