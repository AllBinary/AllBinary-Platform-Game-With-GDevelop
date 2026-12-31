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

(defclass GDIde (JObject)
  ((f_major :initform 0)
   (f_minor :initform 0)
   (f_build :initform 0)
   (f_revision :initform 0)
   (f_author :initform nil)
   (f_packageName :initform nil)
   (f_orientation :initform nil)
   (f_folderProject :initform nil)
   (f_latestCompilationDirectory :initform nil)
   (f_platformSpecificAssets :initform nil)
   (f_loadingScreen :initform nil)
   (f_extensionProperties :initform nil)
   (f_currentPlatformName :initform nil)
   (f_platforms :initform nil)
   (f_objectsGroups :initform nil)
   (f_externalEvents :initform nil)
   (f_eventsFunctionsExtensions :initform nil)))

(defun GDIde.jnew_0 ()
  (let ((this (make-instance 'GDIde)))
    (GDIde.jinit_0 this)
    this))

(defun GDIde.jinit_0 (this)
    
    
    
    
    (setf (slot-value this 'f_author) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_packageName) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_orientation) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    
    (setf (slot-value this 'f_latestCompilationDirectory) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_platformSpecificAssets) (JSONObject.jstatic_NULL_JSONOBJECT))
    (setf (slot-value this 'f_loadingScreen) (JSONObject.jstatic_NULL_JSONOBJECT))
    (setf (slot-value this 'f_extensionProperties) (JSONArray.jstatic_NULL_JSONARRAY))
    (setf (slot-value this 'f_currentPlatformName) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_platforms) (JSONArray.jstatic_NULL_JSONARRAY))
    (setf (slot-value this 'f_objectsGroups) (JSONArray.jstatic_NULL_JSONARRAY))
    (setf (slot-value this 'f_externalEvents) (JSONArray.jstatic_NULL_JSONARRAY))
    (setf (slot-value this 'f_eventsFunctionsExtensions) (JSONArray.jstatic_NULL_JSONARRAY))
  this)

    
(unless (fboundp 'jm_load_1) (defgeneric jm_load_1 (this p1)))
(defmethod jm_load_1 ((this GDIde) _gameAsConfiguration)
  (declare (ignorable this _gameAsConfiguration))
  (let (_gdProjectStrings _versionJSONObject _propertiesJSONObject)
  (declare (ignorable _gdProjectStrings _versionJSONObject _propertiesJSONObject))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf _versionJSONObject (jm_getJSONObject_1 _gameAsConfiguration (slot-value _gdProjectStrings 'f_GD_VERSION)))
        (setf (JR.lexicalField this 'f_major) (jm_getInt_1 _versionJSONObject (slot-value _gdProjectStrings 'f_MAJOR)))
        (setf (JR.lexicalField this 'f_minor) (jm_getInt_1 _versionJSONObject (slot-value _gdProjectStrings 'f_MINOR)))
        (setf (JR.lexicalField this 'f_build) (jm_getInt_1 _versionJSONObject (slot-value _gdProjectStrings 'f_BUILD)))
        (setf (JR.lexicalField this 'f_revision) (jm_getInt_1 _versionJSONObject (slot-value _gdProjectStrings 'f_REVISION)))
        (setf _propertiesJSONObject (jm_getJSONObject_1 _gameAsConfiguration (slot-value _gdProjectStrings 'f_PROPERTIES)))
        (setf (JR.lexicalField this 'f_author) (jm_getString_1 _propertiesJSONObject (slot-value _gdProjectStrings 'f_AUTHOR)))
        (setf (JR.lexicalField this 'f_packageName) (jm_getString_1 _propertiesJSONObject (slot-value _gdProjectStrings 'f_PACKAGE_NAME)))
        (setf (JR.lexicalField this 'f_orientation) (jm_getString_1 _propertiesJSONObject (slot-value _gdProjectStrings 'f_ORIENTATION)))
        (setf (JR.lexicalField this 'f_folderProject) (jm_getBoolean_1 _propertiesJSONObject (slot-value _gdProjectStrings 'f_FOLDER_PROJECT)))
        (setf (JR.lexicalField this 'f_latestCompilationDirectory) (jm_getString_1 _propertiesJSONObject (slot-value _gdProjectStrings 'f_LATEST_COMPILATION_DIRECTORY)))
        (setf (JR.lexicalField this 'f_platformSpecificAssets) (jm_getJSONObject_1 _propertiesJSONObject (slot-value _gdProjectStrings 'f_PLATFORM_SPECIFIC_ASSETS)))
        (setf (JR.lexicalField this 'f_loadingScreen) (jm_getJSONObject_1 _propertiesJSONObject (slot-value _gdProjectStrings 'f_LOADING_SCREEN)))
        (setf (JR.lexicalField this 'f_extensionProperties) (if (jm_has_1 _propertiesJSONObject (slot-value _gdProjectStrings 'f_EXTENSION_PROPERTIES)) (jm_getJSONArray_1 _propertiesJSONObject (slot-value _gdProjectStrings 'f_EXTENSION_PROPERTIES)) (JSONArray.jstatic_NULL_JSONARRAY)))
        (setf (JR.lexicalField this 'f_currentPlatformName) (jm_getString_1 _propertiesJSONObject (slot-value _gdProjectStrings 'f_CURRENT_PLATFORM)))
        (setf (JR.lexicalField this 'f_platforms) (jm_getJSONArray_1 _propertiesJSONObject (slot-value _gdProjectStrings 'f_PLATFORMS)))
        (setf (JR.lexicalField this 'f_objectsGroups) (jm_getJSONArray_1 _gameAsConfiguration (slot-value _gdProjectStrings 'f_OBJECT_GROUPS)))
        (setf (JR.lexicalField this 'f_externalEvents) (jm_getJSONArray_1 _gameAsConfiguration (slot-value _gdProjectStrings 'f_EXTERNAL_EVENTS)))
        (setf (JR.lexicalField this 'f_eventsFunctionsExtensions) (jm_getJSONArray_1 _gameAsConfiguration (slot-value _gdProjectStrings 'f_EVENTS_FUNCTIONS_EXTENSIONS))))))


(JR.classPackage "GDIde" "org.allbinary.gdevelop.json")

