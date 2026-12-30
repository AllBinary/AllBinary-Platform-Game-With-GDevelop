#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Double.rkt"
  "../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../org/allbinary/util/ABHashMap.rkt" (ABHashMap.jnew_0)])
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define GDEffect%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDEffect")
    (field [f_name JR.null])
    (field [f_effectType JR.null])
    (field [f_doubleParameterMap JR.null])
    (field [f_stringParameterMap JR.null])
    (field [f_booleanParameterMap JR.null])))
(define (GDEffect.jclassValue) GDEffect%)
(JR.registerType "GDEffect" GDEffect%)

(define (GDEffect.jinit_1 this _jsonObject)
    
    
    (set-field! f_doubleParameterMap this (ABHashMap.jnew_0))
    (set-field! f_stringParameterMap this (ABHashMap.jnew_0))
    (set-field! f_booleanParameterMap this (ABHashMap.jnew_0))
    (let ([_gdProjectStrings JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_name this (JR.send _jsonObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)))
        (JR.set-field! f_effectType this (JR.send _jsonObject jm_getString_1 (JR.get-field f_EFFECT_TYPE _gdProjectStrings))))))
(define (GDEffect.jnew_1 _jsonObject)
  (define this (new GDEffect% [jclass "GDEffect"]))
  (GDEffect.jinit_1 this _jsonObject)
  this)



