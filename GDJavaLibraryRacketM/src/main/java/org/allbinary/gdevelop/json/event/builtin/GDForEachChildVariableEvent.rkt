#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./GDStandardEvent.rkt")
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDStandardEvent.rkt"))

(define GDForEachChildVariableEvent%
  (class GDStandardEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.builtin.GDForEachChildVariableEvent")
    (field [f_valueIteratorVariableName JR.null])
    (field [f_keyIteratorVariableName JR.null])
    (field [f_iterableVariableName JR.null])))
(define (GDForEachChildVariableEvent.jclassValue) GDForEachChildVariableEvent%)
(JR.registerType "GDForEachChildVariableEvent" GDForEachChildVariableEvent%)

(JR.registerClass! GDForEachChildVariableEvent% GDStandardEvent% #f)

(define (GDForEachChildVariableEvent.jinit_2 this _type _jsonObject)
  (GDStandardEvent.jinit_2 this _type _jsonObject)
    
    
    
    (let ([_gdProjectStrings JR.null])
      (let/ec jreturn
        (void)
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_valueIteratorVariableName this (JR.send _jsonObject jm_getString_1 (JR.get-field f_VALUE_ITERATOR_VARIABLE_NAME _gdProjectStrings)))
        (JR.set-field! f_keyIteratorVariableName this (JR.send _jsonObject jm_getString_1 (JR.get-field f_KEY_ITERATOR_VARIABLE_NAME _gdProjectStrings)))
        (JR.set-field! f_iterableVariableName this (JR.send _jsonObject jm_getString_1 (JR.get-field f_ITERABLE_VARIABLE_NAME _gdProjectStrings))))))
(define (GDForEachChildVariableEvent.jnew_2 _type _jsonObject)
  (JR.clinitChain GDStandardEvent%)
  (define this (new GDForEachChildVariableEvent% [jclass "GDForEachChildVariableEvent"]))
  (GDForEachChildVariableEvent.jinit_2 this _type _jsonObject)
  this)



