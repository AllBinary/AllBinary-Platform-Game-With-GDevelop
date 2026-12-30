#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/gdevelop/json/event/GDEvent.rkt")
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/event/GDInstruction.rkt" (GDInstruction.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDEventFactory.rkt" (GDEventFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/gdevelop/json/event/GDEvent.rkt"))

(define GDStandardEvent%
  (class GDEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.builtin.GDStandardEvent")
    (field [f_conditionList JR.null])
    (field [f_actionList JR.null])
    (field [f_eventList JR.null])))
(define (GDStandardEvent.jclassValue) GDStandardEvent%)
(JR.registerType "GDStandardEvent" GDStandardEvent%)

(JR.registerClass! GDStandardEvent% GDEvent% #f)

(define (GDStandardEvent.jinit_2 this _type _jsonObject)
  (GDEvent.jinit_2 this _type _jsonObject)
    (set-field! f_conditionList this (BasicArrayListD.jnew_0))
    (set-field! f_actionList this (BasicArrayListD.jnew_0))
    (set-field! f_eventList this (BasicArrayListD.jnew_0))
    (let ([_gdProjectStrings JR.null][_eventFactory JR.null][_conditionJSONArray JR.null][_size JR.null][_nextJSONObject JR.null][_index JR.null][_actionJSONArray JR.null][_eventJSONArray JR.null])
      (let/ec jreturn
        (void)
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (set! _eventFactory (GDEventFactory.jm_getInstance_0))
        (set! _conditionJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_CONDITIIONS _gdProjectStrings)))
        (set! _size (JR.valueCall _conditionJSONArray 'jm_length_0))
        (set! _nextJSONObject JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextJSONObject (JR.send _conditionJSONArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_conditionList this) jm_add_1 (GDInstruction.jnew_1 _nextJSONObject)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _actionJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_ACTIONS _gdProjectStrings)))
        (set! _size (JR.valueCall _actionJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextJSONObject (JR.send _actionJSONArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_actionList this) jm_add_1 (GDInstruction.jnew_1 _nextJSONObject)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (JR.send _jsonObject jm_has_1 (JR.get-field f_EVENTS _gdProjectStrings))
            (begin
            (set! _eventJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_EVENTS _gdProjectStrings)))
            (set! _size (JR.valueCall _eventJSONArray 'jm_length_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _nextJSONObject (JR.send _eventJSONArray jm_getJSONObject_1 _index))
                (JR.send (JR.get-field f_eventList this) jm_add_1 (JR.send _eventFactory jm_create_1 _nextJSONObject)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (GDStandardEvent.jnew_2 _type _jsonObject)
  (JR.clinitChain GDEvent%)
  (define this (new GDStandardEvent% [jclass "GDStandardEvent"]))
  (GDStandardEvent.jinit_2 this _type _jsonObject)
  this)



