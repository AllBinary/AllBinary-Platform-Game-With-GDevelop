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
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/event/GDExpression.rkt" (GDExpression.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDEventFactory.rkt" (GDEventFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/gdevelop/json/event/GDEvent.rkt"))

(define GDGroupEvent%
  (class GDEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.builtin.GDGroupEvent")
    (field [f_name JR.null])
    (field [f_source JR.null])
    (field [f_creationTime 0])
    (field [f_colorR 0])
    (field [f_colorG 0])
    (field [f_colorB 0])
    (field [f_parametersExpressionList JR.null])
    (field [f_eventList JR.null])))
(define (GDGroupEvent.jclassValue) GDGroupEvent%)
(JR.registerType "GDGroupEvent" GDGroupEvent%)

(JR.registerClass! GDGroupEvent% GDEvent% #f)

(define (GDGroupEvent.jinit_2 this _type _jsonObject)
  (GDEvent.jinit_2 this _type _jsonObject)
    
    
    
    
    
    
    (set-field! f_parametersExpressionList this (BasicArrayListD.jnew_0))
    (set-field! f_eventList this (BasicArrayListD.jnew_0))
    (let ([_gdProjectStrings JR.null][_eventFactory JR.null][_expressionJSONArray JR.null][_size JR.null][_nextJSONObject JR.null][_index JR.null][_eventJSONArray JR.null])
      (let/ec jreturn
        (void)
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (set! _eventFactory (GDEventFactory.jm_getInstance_0))
        (JR.set-field! f_name this (JR.send _jsonObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)))
        (JR.set-field! f_source this (JR.send _jsonObject jm_getString_1 (JR.get-field f_SOURCE _gdProjectStrings)))
        (JR.set-field! f_creationTime this (JR.send _jsonObject jm_getInt_1 (JR.get-field f_CREATION_TIME _gdProjectStrings)))
        (JR.set-field! f_colorR this (JR.send _jsonObject jm_getInt_1 (JR.get-field f_COLOR_R _gdProjectStrings)))
        (JR.set-field! f_colorG this (JR.send _jsonObject jm_getInt_1 (JR.get-field f_COLOR_G _gdProjectStrings)))
        (JR.set-field! f_colorB this (JR.send _jsonObject jm_getInt_1 (JR.get-field f_COLOR_B _gdProjectStrings)))
        (set! _expressionJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_PARAMETERS _gdProjectStrings)))
        (set! _size (JR.valueCall _expressionJSONArray 'jm_length_0))
        (set! _nextJSONObject JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (JR.get-field f_parametersExpressionList this) jm_add_1 (GDExpression.jnew_1 (JR.send _expressionJSONArray jm_getString_1 _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _eventJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_EVENTS _gdProjectStrings)))
        (set! _size (JR.valueCall _eventJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextJSONObject (JR.send _eventJSONArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_eventList this) jm_add_1 (JR.send _eventFactory jm_create_1 _nextJSONObject)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (GDGroupEvent.jnew_2 _type _jsonObject)
  (JR.clinitChain GDEvent%)
  (define this (new GDGroupEvent% [jclass "GDGroupEvent"]))
  (GDGroupEvent.jinit_2 this _type _jsonObject)
  this)



