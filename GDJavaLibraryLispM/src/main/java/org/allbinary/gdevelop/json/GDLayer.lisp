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

(defclass GDLayer (JObject)
  ((f_name :initform nil)
   (f_isVisible :initform nil)
   (f_isLightingLayer :initform nil)
   (f_followBaseLayerCamera :initform nil)
   (f_ambientLightBasicColor :initform nil)
   (f_cameraList :initform nil)
   (f_effectsList :initform nil)))

    
(defun GDLayer.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDLayer)))
    (GDLayer.jinit_1 this _jsonObject)
    this))

(defun GDLayer.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    
    
    
    
    
    (setf (slot-value this 'f_cameraList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_effectsList) (BasicArrayListD.jnew_0))
  (let (_gdProjectStrings _name _isVisible _isLightingLayer _followBaseLayerCamera _ambientLightBasicColor _camerasJSONArray _size _nextJSONObject _index)
  (declare (ignorable _gdProjectStrings _name _isVisible _isLightingLayer _followBaseLayerCamera _ambientLightBasicColor _camerasJSONArray _size _nextJSONObject _index))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf _name nil)
        (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_NAME))
            (progn
            (setf _name (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_NAME))))
            (progn
            (setf _name (Integer.jm_toHexString_1 (jm_hashCode_0 this)))))
        (setf (JR.lexicalField this 'f_name) _name)
        (setf _isVisible nil)
        (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_VISIBILITY))
            (progn
            (setf _isVisible (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_VISIBILITY))))
            (progn
            (setf _isVisible nil)))
        (setf (JR.lexicalField this 'f_isVisible) _isVisible)
        (setf _isLightingLayer nil)
        (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_IS_LIGHTING_LAYER))
            (progn
            (setf _isLightingLayer (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_IS_LIGHTING_LAYER))))
            (progn
            (setf _isLightingLayer nil)))
        (setf (JR.lexicalField this 'f_isLightingLayer) _isLightingLayer)
        (setf _followBaseLayerCamera nil)
        (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_FOLLOW_BASE_LAYER_CAMERA))
            (progn
            (setf _followBaseLayerCamera (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_FOLLOW_BASE_LAYER_CAMERA))))
            (progn
            (setf _followBaseLayerCamera nil)))
        (setf (JR.lexicalField this 'f_followBaseLayerCamera) _followBaseLayerCamera)
        (setf _ambientLightBasicColor nil)
        (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_AMBIENT_LIGHT_COLOR_R))
            (progn
            (setf _ambientLightBasicColor (jm_createInstanceARGB_5 (BasicColorFactory.jm_getInstance_0) (slot-value (BasicColorUtil.jm_getInstance_0) 'f_ALPHA) (jm_getInt_1 _jsonObject (slot-value _gdProjectStrings 'f_AMBIENT_LIGHT_COLOR_R)) (jm_getInt_1 _jsonObject (slot-value _gdProjectStrings 'f_AMBIENT_LIGHT_COLOR_G)) (jm_getInt_1 _jsonObject (slot-value _gdProjectStrings 'f_AMBIENT_LIGHT_COLOR_B)) (JR.lexicalField this 'f_name))))
            (progn
            (setf _ambientLightBasicColor (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK))))
        (setf (JR.lexicalField this 'f_ambientLightBasicColor) _ambientLightBasicColor)
        (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_CAMERAS))
            (progn
            (setf _camerasJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_CAMERAS)))
            (setf _size (jm_length_0 _camerasJSONArray))
            (setf _nextJSONObject nil)
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _nextJSONObject (jm_getJSONObject_1 _camerasJSONArray _index))
                (jm_add_1 (JR.lexicalField this 'f_cameraList) (GDLayer.jnew_1 _nextJSONObject)))
                    (setf _index (JR.i32 (+ _index 1))))))))))
  this)


(JR.classPackage "GDLayer" "org.allbinary.gdevelop.json")

