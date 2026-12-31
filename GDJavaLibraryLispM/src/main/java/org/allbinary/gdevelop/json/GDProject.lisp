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

(defclass GDProject (JObject)
  ((f_logUtil :initform nil)
   (f_LOAD :initform nil)
   (f_OBJECTS :initform nil)
   (f_VARIABLES :initform nil)
   (f_LAYOUTS :initform nil)
   (f_EXTERNAL_LAYOUT :initform nil)
   (f_gdIde :initform nil)
   (f_packageName :initform nil)
   (f_name :initform nil)
   (f_version :initform nil)
   (f_gameResolutionSize :initform nil)
   (f_maxFPS :initform 0)
   (f_minFPS :initform 0)
   (f_verticalSyncActivatedByDefault :initform nil)
   (f_scaleMode :initform nil)
   (f_adaptGameResolutionAtRuntime :initform nil)
   (f_sizeOnStartupMode :initform nil)
   (f_projectUuid :initform nil)
   (f_resourcesManager :initform nil)
   (f_objectList :initform nil)
   (f_variableList :initform nil)
   (f_layoutList :initform nil)
   (f_externalLayoutList :initform nil)))

(defun GDProject.jnew_0 ()
  (let ((this (make-instance 'GDProject)))
    (GDProject.jinit_0 this)
    this))

(defun GDProject.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_LOAD) "load")
    (setf (slot-value this 'f_OBJECTS) "GDObjects: ")
    (setf (slot-value this 'f_VARIABLES) "GDVariables: ")
    (setf (slot-value this 'f_LAYOUTS) "GDLayouts: ")
    (setf (slot-value this 'f_EXTERNAL_LAYOUT) "GDExternalLayouts: ")
    (setf (slot-value this 'f_gdIde) (GDIde.jnew_0))
    (setf (slot-value this 'f_packageName) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_name) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_version) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_gameResolutionSize) (RectangleFactory.jstatic_SINGLETON))
    
    
    
    (setf (slot-value this 'f_scaleMode) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    
    (setf (slot-value this 'f_sizeOnStartupMode) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_projectUuid) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_resourcesManager) (GDResourcesManager.jstatic_NULL_GDRESOURCEMANAGER))
    (setf (slot-value this 'f_objectList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_variableList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_layoutList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_externalLayoutList) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_load_1) (defgeneric jm_load_1 (this p1)))
(defmethod jm_load_1 ((this GDProject) _gameAsConfiguration)
  (declare (ignorable this _gameAsConfiguration))
  (let (_gdProjectStrings _properties _width _height _resourceJSONObject _objectFactory _objectJSONArray _size _objectJSONObject _index _variableJSONArray _layoutsJSONArray _externalLayoutsJSONArray)
  (declare (ignorable _gdProjectStrings _properties _width _height _resourceJSONObject _objectFactory _objectJSONArray _size _objectJSONObject _index _variableJSONArray _layoutsJSONArray _externalLayoutsJSONArray))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (jm_load_1 (JR.lexicalField this 'f_gdIde) _gameAsConfiguration)
        (setf _properties (jm_getJSONObject_1 _gameAsConfiguration (slot-value _gdProjectStrings 'f_PROPERTIES)))
        (setf (JR.lexicalField this 'f_packageName) (jm_getString_1 _properties (slot-value _gdProjectStrings 'f_PACKAGE_NAME)))
        (setf (JR.lexicalField this 'f_name) (jm_getString_1 _properties (slot-value _gdProjectStrings 'f_NAME)))
        (setf (JR.lexicalField this 'f_version) (jm_getString_1 _properties (slot-value _gdProjectStrings 'f_VERSION)))
        (setf _width (jm_getInt_1 _properties (slot-value _gdProjectStrings 'f_WINDOW_WIDTH)))
        (setf _height (jm_getInt_1 _properties (slot-value _gdProjectStrings 'f_WINDOW_HEIGHT)))
        (setf (JR.lexicalField this 'f_gameResolutionSize) (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) _width _height))
        (setf (JR.lexicalField this 'f_maxFPS) (jm_getInt_1 _properties (slot-value _gdProjectStrings 'f_MAX_FPS)))
        (setf (JR.lexicalField this 'f_minFPS) (jm_getInt_1 _properties (slot-value _gdProjectStrings 'f_MIN_FPS)))
        (setf (JR.lexicalField this 'f_verticalSyncActivatedByDefault) (jm_getBoolean_1 _properties (slot-value _gdProjectStrings 'f_VERTICAL_SYNC)))
        (setf (JR.lexicalField this 'f_scaleMode) (jm_getString_1 _properties (slot-value _gdProjectStrings 'f_SCALE_MODE)))
        (setf (JR.lexicalField this 'f_adaptGameResolutionAtRuntime) (and (jm_has_1 _properties (slot-value _gdProjectStrings 'f_ADAPT_GAME_RESOLUTION_AT_RUNTIME)) (jm_getBoolean_1 _properties (slot-value _gdProjectStrings 'f_ADAPT_GAME_RESOLUTION_AT_RUNTIME))))
        (setf (JR.lexicalField this 'f_sizeOnStartupMode) (jm_getString_1 _properties (slot-value _gdProjectStrings 'f_SIZE_ON_STARTUP_MODE)))
        (setf (JR.lexicalField this 'f_projectUuid) (if (jm_has_1 _properties (slot-value _gdProjectStrings 'f_PROJECT_UUID)) (jm_getString_1 _properties (slot-value _gdProjectStrings 'f_PROJECT_UUID)) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf _resourceJSONObject (jm_getJSONObject_1 _gameAsConfiguration (slot-value _gdProjectStrings 'f_RESOURCES)))
        (setf (JR.lexicalField this 'f_resourcesManager) (GDResourcesManager.jnew_1 _resourceJSONObject))
        (setf _objectFactory (GDObjectFactory.jm_getInstance_0))
        (setf _objectJSONArray (jm_getJSONArray_1 _gameAsConfiguration (slot-value _gdProjectStrings 'f_OBJECTS)))
        (setf _size (jm_length_0 _objectJSONArray))
        (setf _objectJSONObject nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _objectJSONObject (jm_getJSONObject_1 _objectJSONArray _index))
            (jm_add_1 (JR.lexicalField this 'f_objectList) (jm_create_1 _objectFactory _objectJSONObject)))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_OBJECTS) (JR.str (jm_size_0 (JR.lexicalField this 'f_objectList)))) this (JR.lexicalField this 'f_LOAD))
        (setf _variableJSONArray (jm_getJSONArray_1 _gameAsConfiguration (slot-value _gdProjectStrings 'f_VARIABLES)))
        (setf _size (jm_length_0 _variableJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_variableList) (GDVariable.jnew_1 (jm_getJSONObject_1 _variableJSONArray _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_VARIABLES) (JR.str (jm_size_0 (JR.lexicalField this 'f_variableList)))) this (JR.lexicalField this 'f_LOAD))
        (setf _layoutsJSONArray (jm_getJSONArray_1 _gameAsConfiguration (slot-value _gdProjectStrings 'f_LAYOUTS)))
        (setf _size (jm_length_0 _layoutsJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _objectJSONObject (jm_getJSONObject_1 _layoutsJSONArray _index))
            (jm_add_1 (JR.lexicalField this 'f_layoutList) (GDLayout.jnew_1 _objectJSONObject)))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_LAYOUTS) (JR.str (jm_size_0 (JR.lexicalField this 'f_layoutList)))) this (JR.lexicalField this 'f_LOAD))
        (setf _externalLayoutsJSONArray (jm_getJSONArray_1 _gameAsConfiguration (slot-value _gdProjectStrings 'f_EXTERNAL_LAYOUTS)))
        (setf _size (jm_length_0 _externalLayoutsJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _objectJSONObject (jm_getJSONObject_1 _externalLayoutsJSONArray _index))
            (jm_add_1 (JR.lexicalField this 'f_externalLayoutList) (GDExternalLayout.jnew_1 _objectJSONObject)))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_EXTERNAL_LAYOUT) (JR.str (jm_size_0 (JR.lexicalField this 'f_externalLayoutList)))) this (JR.lexicalField this 'f_LOAD)))))


(JR.classPackage "GDProject" "org.allbinary.gdevelop.json")

