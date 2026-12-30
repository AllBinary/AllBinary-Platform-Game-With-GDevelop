#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/graphics/RectangleFactory.rkt" (RectangleFactory.jstatic_SINGLETON)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDIde.rkt" (GDIde.jnew_0)])
(lazy-require ["./GDResourcesManager.rkt" (GDResourcesManager.jnew_1 GDResourcesManager.jstatic_NULL_GDRESOURCEMANAGER)])
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["./GDObjectFactory.rkt" (GDObjectFactory.jm_getInstance_0)])
(lazy-require ["./GDVariable.rkt" (GDVariable.jnew_1)])
(lazy-require ["./GDLayout.rkt" (GDLayout.jnew_1)])
(lazy-require ["./GDExternalLayout.rkt" (GDExternalLayout.jnew_1)])
(provide (all-defined-out))

(define GDProject%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDProject")
    (field [f_logUtil JR.null])
    (field [f_LOAD JR.null])
    (field [f_OBJECTS JR.null])
    (field [f_VARIABLES JR.null])
    (field [f_LAYOUTS JR.null])
    (field [f_EXTERNAL_LAYOUT JR.null])
    (field [f_gdIde JR.null])
    (field [f_packageName JR.null])
    (field [f_name JR.null])
    (field [f_version JR.null])
    (field [f_gameResolutionSize JR.null])
    (field [f_maxFPS 0])
    (field [f_minFPS 0])
    (field [f_verticalSyncActivatedByDefault #f])
    (field [f_scaleMode JR.null])
    (field [f_adaptGameResolutionAtRuntime #f])
    (field [f_sizeOnStartupMode JR.null])
    (field [f_projectUuid JR.null])
    (field [f_resourcesManager JR.null])
    (field [f_objectList JR.null])
    (field [f_variableList JR.null])
    (field [f_layoutList JR.null])
    (field [f_externalLayoutList JR.null])
    (define/public (jm_load_1 _gameAsConfiguration)
    (let ([_gdProjectStrings JR.null][_properties JR.null][_width JR.null][_height JR.null][_resourceJSONObject JR.null][_objectFactory JR.null][_objectJSONArray JR.null][_size JR.null][_objectJSONObject JR.null][_index JR.null][_variableJSONArray JR.null][_layoutsJSONArray JR.null][_externalLayoutsJSONArray JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.send (JR.get-field f_gdIde this) jm_load_1 _gameAsConfiguration)
        (set! _properties (JR.send _gameAsConfiguration jm_getJSONObject_1 (JR.get-field f_PROPERTIES _gdProjectStrings)))
        (JR.set-field! f_packageName this (JR.send _properties jm_getString_1 (JR.get-field f_PACKAGE_NAME _gdProjectStrings)))
        (JR.set-field! f_name this (JR.send _properties jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)))
        (JR.set-field! f_version this (JR.send _properties jm_getString_1 (JR.get-field f_VERSION _gdProjectStrings)))
        (set! _width (JR.send _properties jm_getInt_1 (JR.get-field f_WINDOW_WIDTH _gdProjectStrings)))
        (set! _height (JR.send _properties jm_getInt_1 (JR.get-field f_WINDOW_HEIGHT _gdProjectStrings)))
        (JR.set-field! f_gameResolutionSize this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)) _width _height))
        (JR.set-field! f_maxFPS this (JR.send _properties jm_getInt_1 (JR.get-field f_MAX_FPS _gdProjectStrings)))
        (JR.set-field! f_minFPS this (JR.send _properties jm_getInt_1 (JR.get-field f_MIN_FPS _gdProjectStrings)))
        (JR.set-field! f_verticalSyncActivatedByDefault this (JR.send _properties jm_getBoolean_1 (JR.get-field f_VERTICAL_SYNC _gdProjectStrings)))
        (JR.set-field! f_scaleMode this (JR.send _properties jm_getString_1 (JR.get-field f_SCALE_MODE _gdProjectStrings)))
        (JR.set-field! f_adaptGameResolutionAtRuntime this (and (JR.send _properties jm_has_1 (JR.get-field f_ADAPT_GAME_RESOLUTION_AT_RUNTIME _gdProjectStrings)) (JR.send _properties jm_getBoolean_1 (JR.get-field f_ADAPT_GAME_RESOLUTION_AT_RUNTIME _gdProjectStrings))))
        (JR.set-field! f_sizeOnStartupMode this (JR.send _properties jm_getString_1 (JR.get-field f_SIZE_ON_STARTUP_MODE _gdProjectStrings)))
        (JR.set-field! f_projectUuid this (if (JR.send _properties jm_has_1 (JR.get-field f_PROJECT_UUID _gdProjectStrings)) (JR.send _properties jm_getString_1 (JR.get-field f_PROJECT_UUID _gdProjectStrings)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (set! _resourceJSONObject (JR.send _gameAsConfiguration jm_getJSONObject_1 (JR.get-field f_RESOURCES _gdProjectStrings)))
        (JR.set-field! f_resourcesManager this (GDResourcesManager.jnew_1 _resourceJSONObject))
        (set! _objectFactory (GDObjectFactory.jm_getInstance_0))
        (set! _objectJSONArray (JR.send _gameAsConfiguration jm_getJSONArray_1 (JR.get-field f_OBJECTS _gdProjectStrings)))
        (set! _size (JR.valueCall _objectJSONArray 'jm_length_0))
        (set! _objectJSONObject JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _objectJSONObject (JR.send _objectJSONArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_objectList this) jm_add_1 (JR.send _objectFactory jm_create_1 _objectJSONObject)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_OBJECTS this) (JR.str (JR.send (JR.get-field f_objectList this) jm_size_0))) this (JR.get-field f_LOAD this))
        (set! _variableJSONArray (JR.send _gameAsConfiguration jm_getJSONArray_1 (JR.get-field f_VARIABLES _gdProjectStrings)))
        (set! _size (JR.valueCall _variableJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (JR.get-field f_variableList this) jm_add_1 (GDVariable.jnew_1 (JR.send _variableJSONArray jm_getJSONObject_1 _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_VARIABLES this) (JR.str (JR.send (JR.get-field f_variableList this) jm_size_0))) this (JR.get-field f_LOAD this))
        (set! _layoutsJSONArray (JR.send _gameAsConfiguration jm_getJSONArray_1 (JR.get-field f_LAYOUTS _gdProjectStrings)))
        (set! _size (JR.valueCall _layoutsJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _objectJSONObject (JR.send _layoutsJSONArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_layoutList this) jm_add_1 (GDLayout.jnew_1 _objectJSONObject)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_LAYOUTS this) (JR.str (JR.send (JR.get-field f_layoutList this) jm_size_0))) this (JR.get-field f_LOAD this))
        (set! _externalLayoutsJSONArray (JR.send _gameAsConfiguration jm_getJSONArray_1 (JR.get-field f_EXTERNAL_LAYOUTS _gdProjectStrings)))
        (set! _size (JR.valueCall _externalLayoutsJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _objectJSONObject (JR.send _externalLayoutsJSONArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_externalLayoutList this) jm_add_1 (GDExternalLayout.jnew_1 _objectJSONObject)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_EXTERNAL_LAYOUT this) (JR.str (JR.send (JR.get-field f_externalLayoutList this) jm_size_0))) this (JR.get-field f_LOAD this)))))))
(define (GDProject.jclassValue) GDProject%)
(JR.registerType "GDProject" GDProject%)

(define (GDProject.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_LOAD this "load")
    (set-field! f_OBJECTS this "GDObjects: ")
    (set-field! f_VARIABLES this "GDVariables: ")
    (set-field! f_LAYOUTS this "GDLayouts: ")
    (set-field! f_EXTERNAL_LAYOUT this "GDExternalLayouts: ")
    (set-field! f_gdIde this (GDIde.jnew_0))
    (set-field! f_packageName this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_name this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_version this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_gameResolutionSize this (RectangleFactory.jstatic_SINGLETON))
    
    
    
    (set-field! f_scaleMode this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    
    (set-field! f_sizeOnStartupMode this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_projectUuid this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_resourcesManager this (GDResourcesManager.jstatic_NULL_GDRESOURCEMANAGER))
    (set-field! f_objectList this (BasicArrayListD.jnew_0))
    (set-field! f_variableList this (BasicArrayListD.jnew_0))
    (set-field! f_layoutList this (BasicArrayListD.jnew_0))
    (set-field! f_externalLayoutList this (BasicArrayListD.jnew_0))
  (void))
(define (GDProject.jnew_0)
  (define this (new GDProject% [jclass "GDProject"]))
  (GDProject.jinit_0 this)
  this)



