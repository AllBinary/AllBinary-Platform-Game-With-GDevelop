#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Double.rkt")
(lazy-require ["../../../../org/allbinary/util/ABHashMap.rkt" (ABHashMap.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["./GDVariable.rkt" (GDVariable.jnew_1)])
(provide (all-defined-out))

(define GDInitialInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDInitialInstance")
    (field [f_numberPropertiesMap JR.null])
    (field [f_stringPropertiesMap JR.null])
    (field [f_name JR.null])
    (field [f_x 0.0])
    (field [f_y 0.0])
    (field [f_angle 0.0])
    (field [f_zOrder 0])
    (field [f_layer JR.null])
    (field [f_personalizedSize #f])
    (field [f_width 0.0])
    (field [f_height 0.0])
    (field [f_initialVariableList JR.null])
    (field [f_persistentUuid JR.null])))
(define (GDInitialInstance.jclassValue) GDInitialInstance%)
(JR.registerType "GDInitialInstance" GDInitialInstance%)

(define (GDInitialInstance.jinit_1 this _jsonObject)
    (set-field! f_numberPropertiesMap this (ABHashMap.jnew_0))
    (set-field! f_stringPropertiesMap this (ABHashMap.jnew_0))
    
    
    
    
    
    
    
    
    
    (set-field! f_initialVariableList this (BasicArrayListD.jnew_0))
    
    (let ([_gdProjectStrings JR.null][_numberPropertiesJSONArray JR.null][_size JR.null][_nextJSONObject JR.null][_name JR.null][_valueAsDouble JR.null][_index JR.null][_stringPropertiesJSONArray JR.null][_value JR.null][_variableJSONArray JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_name this (JR.send _jsonObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)))
        (JR.set-field! f_x this (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_X _gdProjectStrings)))
        (JR.set-field! f_y this (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_Y _gdProjectStrings)))
        (JR.set-field! f_angle this (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_ANGLE _gdProjectStrings)))
        (JR.set-field! f_zOrder this (JR.send _jsonObject jm_getInt_1 (JR.get-field f_Z_ORDER _gdProjectStrings)))
        (JR.set-field! f_personalizedSize this (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_CUSTOM_SIZE _gdProjectStrings)))
        (JR.set-field! f_layer this (JR.send _jsonObject jm_getString_1 (JR.get-field f_LAYER _gdProjectStrings)))
        (JR.set-field! f_width this (if (or (JR.get-field f_personalizedSize this) (JR.send _jsonObject jm_has_1 (JR.get-field f_WIDTH _gdProjectStrings))) (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_WIDTH _gdProjectStrings)) (JR.toDouble 0)))
        (JR.set-field! f_height this (if (or (JR.get-field f_personalizedSize this) (JR.send _jsonObject jm_has_1 (JR.get-field f_HEIGHT _gdProjectStrings))) (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_HEIGHT _gdProjectStrings)) (JR.toDouble 0)))
        (JR.set-field! f_persistentUuid this (if (JR.send _jsonObject jm_has_1 (JR.get-field f_PERSISTED_UUID _gdProjectStrings)) (JR.send _jsonObject jm_getString_1 (JR.get-field f_PERSISTED_UUID _gdProjectStrings)) ""))
        (set! _numberPropertiesJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_NUMBER_PROPERTIES _gdProjectStrings)))
        (set! _size (JR.valueCall _numberPropertiesJSONArray 'jm_length_0))
        (set! _nextJSONObject JR.null)
        (set! _name JR.null)
        (set! _valueAsDouble JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextJSONObject (JR.send _numberPropertiesJSONArray jm_getJSONObject_1 _index))
            (set! _name (JR.send _nextJSONObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)))
            (set! _valueAsDouble (JR.send _nextJSONObject jm_getDouble_1 (JR.get-field f_VALUE _gdProjectStrings)))
            (JR.send (JR.get-field f_numberPropertiesMap this) jm_put_2 _name _valueAsDouble))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _stringPropertiesJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_STRING_PROPERTIES _gdProjectStrings)))
        (set! _size (JR.valueCall _stringPropertiesJSONArray 'jm_length_0))
        (set! _value JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextJSONObject (JR.send _stringPropertiesJSONArray jm_getJSONObject_1 _index))
            (set! _name (JR.send _nextJSONObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)))
            (set! _value (JR.send _nextJSONObject jm_getString_1 (JR.get-field f_VALUE _gdProjectStrings)))
            (JR.send (JR.get-field f_stringPropertiesMap this) jm_put_2 _name _value))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _variableJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_INITIAL_VARIABLE _gdProjectStrings)))
        (set! _size (JR.valueCall _variableJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (JR.get-field f_initialVariableList this) jm_add_1 (GDVariable.jnew_1 (JR.send _variableJSONArray jm_getJSONObject_1 _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (GDInitialInstance.jnew_1 _jsonObject)
  (define this (new GDInitialInstance% [jclass "GDInitialInstance"]))
  (GDInitialInstance.jinit_1 this _jsonObject)
  this)



