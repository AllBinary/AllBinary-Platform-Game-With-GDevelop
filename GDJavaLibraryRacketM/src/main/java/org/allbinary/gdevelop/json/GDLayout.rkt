#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/gdevelop/json/event/GDEvent.rkt" (GDEvent.jstatic_NULL_GDEVENT)])
(lazy-require ["../../../../org/allbinary/gdevelop/json/event/builtin/GDEventFactory.rkt" (GDEventFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["./GDObjectFactory.rkt" (GDObjectFactory.jm_getInstance_0)])
(lazy-require ["./GDInitialInstance.rkt" (GDInitialInstance.jnew_1)])
(lazy-require ["./GDVariable.rkt" (GDVariable.jnew_1)])
(lazy-require ["./GDLayer.rkt" (GDLayer.jnew_1)])
(lazy-require ["./GDBehavior.rkt" (GDBehavior.jnew_1)])
(provide (all-defined-out))

(define GDLayout%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDLayout")
    (field [f_logUtil JR.null])
    (field [f_name JR.null])
    (field [f_basicColor JR.null])
    (field [f_title JR.null])
    (field [f_standardSortMethod #f])
    (field [f_stopSoundsOnStartup #f])
    (field [f_disableInputWhenNotFocused #f])
    (field [f_objectList JR.null])
    (field [f_initialInstanceList JR.null])
    (field [f_layerList JR.null])
    (field [f_variableList JR.null])
    (field [f_behaviorContentList JR.null])
    (field [f_eventList JR.null])))
(define (GDLayout.jclassValue) GDLayout%)
(JR.registerType "GDLayout" GDLayout%)

(define (GDLayout.jinit_1 this _jsonObject)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    (set-field! f_objectList this (BasicArrayListD.jnew_0))
    (set-field! f_initialInstanceList this (BasicArrayListD.jnew_0))
    (set-field! f_layerList this (BasicArrayListD.jnew_0))
    (set-field! f_variableList this (BasicArrayListD.jnew_0))
    (set-field! f_behaviorContentList this (BasicArrayListD.jnew_0))
    (set-field! f_eventList this (BasicArrayListD.jnew_0))
    (let ([_gdProjectStrings JR.null][_objectFactory JR.null][_objectJSONArray JR.null][_size JR.null][_nextJSONObject JR.null][_index JR.null][_initialInstancesJSONArray JR.null][_variableJSONArray JR.null][_layersJSONArray JR.null][_behaviorsJSONArray JR.null][_eventFactory JR.null][_eventJSONArray JR.null][_event JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_name this (JR.send _jsonObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)))
        (JR.set-field! f_basicColor this (JR.send (BasicColorFactory.jm_getInstance_0) jm_createInstanceARGB_5 (JR.get-field f_ALPHA (BasicColorUtil.jm_getInstance_0)) (JR.send _jsonObject jm_getInt_1 (JR.get-field f_R _gdProjectStrings)) (JR.send _jsonObject jm_getInt_1 (JR.get-field f_G_V _gdProjectStrings)) (JR.send _jsonObject jm_getInt_1 (JR.get-field f_B _gdProjectStrings)) (JR.get-field f_name this)))
        (if (JR.send _jsonObject jm_has_1 (JR.get-field f_TITLE _gdProjectStrings))
            (begin
            (JR.set-field! f_title this (JR.send _jsonObject jm_getString_1 (JR.get-field f_TITLE _gdProjectStrings))))
            (begin
            (JR.set-field! f_title this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))
        (JR.set-field! f_standardSortMethod this (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_STANDARD_SORT_METHOD _gdProjectStrings)))
        (JR.set-field! f_stopSoundsOnStartup this (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_STOP_SOUNDS_ON_STARTUP _gdProjectStrings)))
        (JR.set-field! f_disableInputWhenNotFocused this (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_DISABLE_INPUT_WHEN_NOT_FOCUSED _gdProjectStrings)))
        (set! _objectFactory (GDObjectFactory.jm_getInstance_0))
        (set! _objectJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_OBJECTS _gdProjectStrings)))
        (set! _size (JR.valueCall _objectJSONArray 'jm_length_0))
        (set! _nextJSONObject JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextJSONObject (JR.send _objectJSONArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_objectList this) jm_add_1 (JR.send _objectFactory jm_create_1 _nextJSONObject)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _initialInstancesJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_INSTANCES _gdProjectStrings)))
        (set! _size (JR.valueCall _initialInstancesJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextJSONObject (JR.send _initialInstancesJSONArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_initialInstanceList this) jm_add_1 (GDInitialInstance.jnew_1 _nextJSONObject)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _variableJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_VARIABLES _gdProjectStrings)))
        (set! _size (JR.valueCall _variableJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (JR.get-field f_variableList this) jm_add_1 (GDVariable.jnew_1 (JR.send _variableJSONArray jm_getJSONObject_1 _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _layersJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_LAYERS _gdProjectStrings)))
        (set! _size (JR.valueCall _layersJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextJSONObject (JR.send _layersJSONArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_layerList this) jm_add_1 (GDLayer.jnew_1 _nextJSONObject)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _behaviorsJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_BEHAVIORS_SHARED_DATA _gdProjectStrings)))
        (set! _size (JR.valueCall _behaviorsJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextJSONObject (JR.send _behaviorsJSONArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_behaviorContentList this) jm_add_1 (GDBehavior.jnew_1 _nextJSONObject)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _eventFactory (GDEventFactory.jm_getInstance_0))
        (set! _eventJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_EVENTS _gdProjectStrings)))
        (set! _size (JR.valueCall _eventJSONArray 'jm_length_0))
        (set! _event JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _event (JR.send _eventFactory jm_create_1 (JR.send _eventJSONArray jm_getJSONObject_1 _index)))
            (if (not (eq? _event (GDEvent.jstatic_NULL_GDEVENT)))
                (begin
                (JR.send (JR.get-field f_eventList this) jm_add_1 _event))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings) (JR.newException "Exception")))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (GDLayout.jnew_1 _jsonObject)
  (define this (new GDLayout% [jclass "GDLayout"]))
  (GDLayout.jinit_1 this _jsonObject)
  this)



