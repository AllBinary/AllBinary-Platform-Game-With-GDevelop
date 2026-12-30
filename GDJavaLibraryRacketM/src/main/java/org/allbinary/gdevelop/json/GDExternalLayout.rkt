#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["./GDInitialInstance.rkt" (GDInitialInstance.jnew_1)])
(provide (all-defined-out))

(define GDExternalLayout%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDExternalLayout")
    (field [f_name JR.null])
    (field [f_initialInstanceList JR.null])
    (field [f_associatedLayout JR.null])))
(define (GDExternalLayout.jclassValue) GDExternalLayout%)
(JR.registerType "GDExternalLayout" GDExternalLayout%)

(define (GDExternalLayout.jinit_1 this _jsonObject)
    
    (set-field! f_initialInstanceList this (BasicArrayListD.jnew_0))
    
    (let ([_gdProjectStrings JR.null][_initialInstancesJSONArray JR.null][_size JR.null][_nextJSONObject JR.null][_index JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_name this (JR.send _jsonObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)))
        (set! _initialInstancesJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_INSTANCES _gdProjectStrings)))
        (set! _size (JR.valueCall _initialInstancesJSONArray 'jm_length_0))
        (set! _nextJSONObject JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextJSONObject (JR.send _initialInstancesJSONArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_initialInstanceList this) jm_add_1 (GDInitialInstance.jnew_1 _nextJSONObject)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_associatedLayout this (JR.send _jsonObject jm_getString_1 (JR.get-field f_ASSOCIATED_LAYOUT _gdProjectStrings))))))
(define (GDExternalLayout.jnew_1 _jsonObject)
  (define this (new GDExternalLayout% [jclass "GDExternalLayout"]))
  (GDExternalLayout.jinit_1 this _jsonObject)
  this)



