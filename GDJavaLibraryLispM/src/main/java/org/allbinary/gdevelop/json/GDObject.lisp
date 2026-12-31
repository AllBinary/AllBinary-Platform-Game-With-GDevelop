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

(defclass GDObject (JObject)
  ((f_jsonObject :initform nil)
   (f_type :initform nil)
   (f_name :initform nil)
   (f_tags :initform nil)
   (f_variableList :initform nil)
   (f_effectsList :initform nil)
   (f_behaviorContentList :initform nil)))

    
(defun GDObject.jnew_2 (_type _jsonObject)
  (declare (ignorable _type _jsonObject))
  (let ((this (make-instance 'GDObject)))
    (GDObject.jinit_2 this _type _jsonObject)
    this))

(defun GDObject.jinit_2 (this _type _jsonObject)
  (declare (ignorable this _type _jsonObject))
    
    
    
    
    (setf (slot-value this 'f_variableList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_effectsList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_behaviorContentList) (BasicArrayListD.jnew_0))
  (let (_gdProjectStrings _variableJSONArray _size _index _effectsJSONArray _behaviorsJSONArray)
  (declare (ignorable _gdProjectStrings _variableJSONArray _size _index _effectsJSONArray _behaviorsJSONArray))
    (block jreturn
        (setf (JR.lexicalField this 'f_jsonObject) _jsonObject)
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_type) _type)
        (setf (JR.lexicalField this 'f_name) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_NAME)))
        (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_TAGS))
            (progn
            (setf (JR.lexicalField this 'f_tags) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_TAGS))))
            (progn
            (setf (JR.lexicalField this 'f_tags) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
        (setf _variableJSONArray (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_VARIABLES)) (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_VARIABLES)) (JSONArray.jnew_0)))
        (setf _size (jm_length_0 _variableJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_variableList) (GDVariable.jnew_1 (jm_getJSONObject_1 _variableJSONArray _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_EFFECTS))
            (progn
            (setf _effectsJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_EFFECTS)))
            (setf _size (jm_length_0 _effectsJSONArray))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (jm_add_1 (JR.lexicalField this 'f_effectsList) (GDEffect.jnew_1 (jm_getJSONObject_1 _effectsJSONArray _index))))
                    (setf _index (JR.i32 (+ _index 1))))))))
        (setf _behaviorsJSONArray (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_BEHAVIORS)) (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_BEHAVIORS)) (JSONArray.jnew_0)))
        (setf _size (jm_length_0 _behaviorsJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_behaviorContentList) (GDBehavior.jnew_1 (jm_getJSONObject_1 _behaviorsJSONArray _index))))
                (setf _index (JR.i32 (+ _index 1))))))))
  this)


(JR.classPackage "GDObject" "org.allbinary.gdevelop.json")

