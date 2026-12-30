#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/gdevelop/json/GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDExpression.rkt" (GDExpression.jnew_1)])
(provide (all-defined-out))

(define GDInstruction%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.GDInstruction")
    (field [f_typeValue JR.null])
    (field [f_parametersExpressionList JR.null])))
(define (GDInstruction.jclassValue) GDInstruction%)
(JR.registerType "GDInstruction" GDInstruction%)

(define (GDInstruction.jinit_1 this _jsonObject)
    
    (set-field! f_parametersExpressionList this (BasicArrayListD.jnew_0))
    (let ([_gdProjectStrings JR.null][_typeJSONObject JR.null][_expressionJSONArray JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (set! _typeJSONObject (JR.send _jsonObject jm_getJSONObject_1 (JR.get-field f_TYPE _gdProjectStrings)))
        (JR.set-field! f_typeValue this (JR.send _typeJSONObject jm_getString_1 (JR.get-field f_VALUE _gdProjectStrings)))
        (set! _expressionJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_PARAMETERS _gdProjectStrings)))
        (set! _size (JR.valueCall _expressionJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (JR.get-field f_parametersExpressionList this) jm_add_1 (GDExpression.jnew_1 (JR.send _expressionJSONArray jm_getString_1 _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (GDInstruction.jnew_1 _jsonObject)
  (define this (new GDInstruction% [jclass "GDInstruction"]))
  (GDInstruction.jinit_1 this _jsonObject)
  this)



