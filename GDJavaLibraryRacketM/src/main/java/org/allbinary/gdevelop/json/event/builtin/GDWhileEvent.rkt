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
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/event/GDInstruction.rkt" (GDInstruction.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDStandardEvent.rkt"))

(define GDWhileEvent%
  (class GDStandardEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.builtin.GDWhileEvent")
    (field [f_whileConditionInstructionList JR.null])
    (field [f_infiniteLoopWarning #f])
    (field [f_justCreatedByTheUser #f])))
(define (GDWhileEvent.jclassValue) GDWhileEvent%)
(JR.registerType "GDWhileEvent" GDWhileEvent%)

(JR.registerClass! GDWhileEvent% GDStandardEvent% #f)

(define (GDWhileEvent.jinit_2 this _type _jsonObject)
  (GDStandardEvent.jinit_2 this _type _jsonObject)
    (set-field! f_whileConditionInstructionList this (BasicArrayListD.jnew_0))
    
    
    (let ([_gdProjectStrings JR.null][_whileConditionJSONArray JR.null][_size JR.null][_nextJSONObject JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_justCreatedByTheUser this #f)
        (JR.set-field! f_infiniteLoopWarning this (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_INFINITE_LOOP_WARNING _gdProjectStrings)))
        (set! _whileConditionJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_WHILE_CONDITIONS _gdProjectStrings)))
        (set! _size (JR.valueCall _whileConditionJSONArray 'jm_length_0))
        (set! _nextJSONObject JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextJSONObject (JR.send _whileConditionJSONArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_whileConditionInstructionList this) jm_add_1 (GDInstruction.jnew_1 _nextJSONObject)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (GDWhileEvent.jnew_2 _type _jsonObject)
  (JR.clinitChain GDStandardEvent%)
  (define this (new GDWhileEvent% [jclass "GDWhileEvent"]))
  (GDWhileEvent.jinit_2 this _type _jsonObject)
  this)



