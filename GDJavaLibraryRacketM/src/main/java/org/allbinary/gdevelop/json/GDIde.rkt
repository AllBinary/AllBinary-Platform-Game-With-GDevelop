#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/json/JSONArray.rkt" (JSONArray.jstatic_NULL_JSONARRAY)])
(lazy-require ["../../../../org/json/JSONObject.rkt" (JSONObject.jstatic_NULL_JSONOBJECT)])
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define GDIde%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDIde")
    (field [f_major 0])
    (field [f_minor 0])
    (field [f_build 0])
    (field [f_revision 0])
    (field [f_author JR.null])
    (field [f_packageName JR.null])
    (field [f_orientation JR.null])
    (field [f_folderProject #f])
    (field [f_latestCompilationDirectory JR.null])
    (field [f_platformSpecificAssets JR.null])
    (field [f_loadingScreen JR.null])
    (field [f_extensionProperties JR.null])
    (field [f_currentPlatformName JR.null])
    (field [f_platforms JR.null])
    (field [f_objectsGroups JR.null])
    (field [f_externalEvents JR.null])
    (field [f_eventsFunctionsExtensions JR.null])
    (define/public (jm_load_1 _gameAsConfiguration)
    (let ([_gdProjectStrings JR.null][_versionJSONObject JR.null][_propertiesJSONObject JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (set! _versionJSONObject (JR.send _gameAsConfiguration jm_getJSONObject_1 (JR.get-field f_GD_VERSION _gdProjectStrings)))
        (JR.set-field! f_major this (JR.send _versionJSONObject jm_getInt_1 (JR.get-field f_MAJOR _gdProjectStrings)))
        (JR.set-field! f_minor this (JR.send _versionJSONObject jm_getInt_1 (JR.get-field f_MINOR _gdProjectStrings)))
        (JR.set-field! f_build this (JR.send _versionJSONObject jm_getInt_1 (JR.get-field f_BUILD _gdProjectStrings)))
        (JR.set-field! f_revision this (JR.send _versionJSONObject jm_getInt_1 (JR.get-field f_REVISION _gdProjectStrings)))
        (set! _propertiesJSONObject (JR.send _gameAsConfiguration jm_getJSONObject_1 (JR.get-field f_PROPERTIES _gdProjectStrings)))
        (JR.set-field! f_author this (JR.send _propertiesJSONObject jm_getString_1 (JR.get-field f_AUTHOR _gdProjectStrings)))
        (JR.set-field! f_packageName this (JR.send _propertiesJSONObject jm_getString_1 (JR.get-field f_PACKAGE_NAME _gdProjectStrings)))
        (JR.set-field! f_orientation this (JR.send _propertiesJSONObject jm_getString_1 (JR.get-field f_ORIENTATION _gdProjectStrings)))
        (JR.set-field! f_folderProject this (JR.send _propertiesJSONObject jm_getBoolean_1 (JR.get-field f_FOLDER_PROJECT _gdProjectStrings)))
        (JR.set-field! f_latestCompilationDirectory this (JR.send _propertiesJSONObject jm_getString_1 (JR.get-field f_LATEST_COMPILATION_DIRECTORY _gdProjectStrings)))
        (JR.set-field! f_platformSpecificAssets this (JR.send _propertiesJSONObject jm_getJSONObject_1 (JR.get-field f_PLATFORM_SPECIFIC_ASSETS _gdProjectStrings)))
        (JR.set-field! f_loadingScreen this (JR.send _propertiesJSONObject jm_getJSONObject_1 (JR.get-field f_LOADING_SCREEN _gdProjectStrings)))
        (JR.set-field! f_extensionProperties this (if (JR.send _propertiesJSONObject jm_has_1 (JR.get-field f_EXTENSION_PROPERTIES _gdProjectStrings)) (JR.send _propertiesJSONObject jm_getJSONArray_1 (JR.get-field f_EXTENSION_PROPERTIES _gdProjectStrings)) (JSONArray.jstatic_NULL_JSONARRAY)))
        (JR.set-field! f_currentPlatformName this (JR.send _propertiesJSONObject jm_getString_1 (JR.get-field f_CURRENT_PLATFORM _gdProjectStrings)))
        (JR.set-field! f_platforms this (JR.send _propertiesJSONObject jm_getJSONArray_1 (JR.get-field f_PLATFORMS _gdProjectStrings)))
        (JR.set-field! f_objectsGroups this (JR.send _gameAsConfiguration jm_getJSONArray_1 (JR.get-field f_OBJECT_GROUPS _gdProjectStrings)))
        (JR.set-field! f_externalEvents this (JR.send _gameAsConfiguration jm_getJSONArray_1 (JR.get-field f_EXTERNAL_EVENTS _gdProjectStrings)))
        (JR.set-field! f_eventsFunctionsExtensions this (JR.send _gameAsConfiguration jm_getJSONArray_1 (JR.get-field f_EVENTS_FUNCTIONS_EXTENSIONS _gdProjectStrings))))))))
(define (GDIde.jclassValue) GDIde%)
(JR.registerType "GDIde" GDIde%)

(define (GDIde.jinit_0 this)
    
    
    
    
    (set-field! f_author this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_packageName this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_orientation this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    
    (set-field! f_latestCompilationDirectory this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_platformSpecificAssets this (JSONObject.jstatic_NULL_JSONOBJECT))
    (set-field! f_loadingScreen this (JSONObject.jstatic_NULL_JSONOBJECT))
    (set-field! f_extensionProperties this (JSONArray.jstatic_NULL_JSONARRAY))
    (set-field! f_currentPlatformName this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_platforms this (JSONArray.jstatic_NULL_JSONARRAY))
    (set-field! f_objectsGroups this (JSONArray.jstatic_NULL_JSONARRAY))
    (set-field! f_externalEvents this (JSONArray.jstatic_NULL_JSONARRAY))
    (set-field! f_eventsFunctionsExtensions this (JSONArray.jstatic_NULL_JSONARRAY))
  (void))
(define (GDIde.jnew_0)
  (define this (new GDIde% [jclass "GDIde"]))
  (GDIde.jinit_0 this)
  this)



