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
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/json/JSONArray.rkt" (JSONArray.jnew_0)])
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["./GDVariable.rkt" (GDVariable.jnew_1)])
(lazy-require ["./GDEffect.rkt" (GDEffect.jnew_1)])
(lazy-require ["./GDBehavior.rkt" (GDBehavior.jnew_1)])
(provide (all-defined-out))

(define GDObject%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDObject")
    (field [f_jsonObject JR.null])
    (field [f_type JR.null])
    (field [f_name JR.null])
    (field [f_tags JR.null])
    (field [f_variableList JR.null])
    (field [f_effectsList JR.null])
    (field [f_behaviorContentList JR.null])))
(define (GDObject.jclassValue) GDObject%)
(JR.registerType "GDObject" GDObject%)

(define (GDObject.jinit_2 this _type _jsonObject)
    
    
    
    
    (set-field! f_variableList this (BasicArrayListD.jnew_0))
    (set-field! f_effectsList this (BasicArrayListD.jnew_0))
    (set-field! f_behaviorContentList this (BasicArrayListD.jnew_0))
    (let ([_gdProjectStrings JR.null][_variableJSONArray JR.null][_size JR.null][_index JR.null][_effectsJSONArray JR.null][_behaviorsJSONArray JR.null])
      (let/ec jreturn
        (JR.set-field! f_jsonObject this _jsonObject)
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_type this _type)
        (JR.set-field! f_name this (JR.send _jsonObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)))
        (if (JR.send _jsonObject jm_has_1 (JR.get-field f_TAGS _gdProjectStrings))
            (begin
            (JR.set-field! f_tags this (JR.send _jsonObject jm_getString_1 (JR.get-field f_TAGS _gdProjectStrings))))
            (begin
            (JR.set-field! f_tags this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))
        (set! _variableJSONArray (if (JR.send _jsonObject jm_has_1 (JR.get-field f_VARIABLES _gdProjectStrings)) (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_VARIABLES _gdProjectStrings)) (JSONArray.jnew_0)))
        (set! _size (JR.valueCall _variableJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (JR.get-field f_variableList this) jm_add_1 (GDVariable.jnew_1 (JR.send _variableJSONArray jm_getJSONObject_1 _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (JR.send _jsonObject jm_has_1 (JR.get-field f_EFFECTS _gdProjectStrings))
            (begin
            (set! _effectsJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_EFFECTS _gdProjectStrings)))
            (set! _size (JR.valueCall _effectsJSONArray 'jm_length_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (JR.send (JR.get-field f_effectsList this) jm_add_1 (GDEffect.jnew_1 (JR.send _effectsJSONArray jm_getJSONObject_1 _index))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (set! _behaviorsJSONArray (if (JR.send _jsonObject jm_has_1 (JR.get-field f_BEHAVIORS _gdProjectStrings)) (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_BEHAVIORS _gdProjectStrings)) (JSONArray.jnew_0)))
        (set! _size (JR.valueCall _behaviorsJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (JR.get-field f_behaviorContentList this) jm_add_1 (GDBehavior.jnew_1 (JR.send _behaviorsJSONArray jm_getJSONObject_1 _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (GDObject.jnew_2 _type _jsonObject)
  (define this (new GDObject% [jclass "GDObject"]))
  (GDObject.jinit_2 this _type _jsonObject)
  this)



