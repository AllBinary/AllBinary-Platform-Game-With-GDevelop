#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/event/GDEvent.rkt" (GDEvent.jnew_2 GDEvent.jstatic_NULL_GDEVENT)])
(lazy-require ["./GDEventTypeFactory.rkt" (GDEventTypeFactory.jm_getInstance_0)])
(lazy-require ["./GDWhileEvent.rkt" (GDWhileEvent.jnew_2)])
(lazy-require ["./GDStandardEvent.rkt" (GDStandardEvent.jnew_2)])
(lazy-require ["./GDRepeatEvent.rkt" (GDRepeatEvent.jnew_2)])
(lazy-require ["./GDLinkEvent.rkt" (GDLinkEvent.jnew_2)])
(lazy-require ["./GDGroupEvent.rkt" (GDGroupEvent.jnew_2)])
(lazy-require ["./GDForEachChildVariableEvent.rkt" (GDForEachChildVariableEvent.jnew_2)])
(lazy-require ["./GDForEachEvent.rkt" (GDForEachEvent.jnew_2)])
(lazy-require ["./GDCommentEvent.rkt" (GDCommentEvent.jnew_2)])
(provide (all-defined-out))

(define GDEventFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.builtin.GDEventFactory")
    (define/public (jm_create_1 _jsonObject)
    (let ([_gdProjectStrings JR.null][_eventTypeFactory JR.null][_type JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (set! _eventTypeFactory (GDEventTypeFactory.jm_getInstance_0))
        (set! _type (JR.send _jsonObject jm_getString_1 (JR.get-field f_TYPE _gdProjectStrings)))
        (when (equal? "BuiltinCommonInstructions::JsCode" _type)
            (begin
            (jreturn (GDEvent.jnew_2 _type _jsonObject))))
        (set! _type (JR.send _eventTypeFactory jm_get_1 _type))
        (if (eq? _type (JR.get-field f_COMMENT _eventTypeFactory))
            (begin
            (jreturn (GDCommentEvent.jnew_2 _type _jsonObject)))
            (if (eq? _type (JR.get-field f_FOR_EACH _eventTypeFactory))
            (begin
            (jreturn (GDForEachEvent.jnew_2 _type _jsonObject)))
            (if (eq? _type (JR.get-field f_FOR_EACH_CHILD _eventTypeFactory))
            (begin
            (jreturn (GDForEachChildVariableEvent.jnew_2 _type _jsonObject)))
            (if (eq? _type (JR.get-field f_GROUP _eventTypeFactory))
            (begin
            (jreturn (GDGroupEvent.jnew_2 _type _jsonObject)))
            (if (eq? _type (JR.get-field f_LINK _eventTypeFactory))
            (begin
            (jreturn (GDLinkEvent.jnew_2 _type _jsonObject)))
            (if (eq? _type (JR.get-field f_REPEAT _eventTypeFactory))
            (begin
            (jreturn (GDRepeatEvent.jnew_2 _type _jsonObject)))
            (if (eq? _type (JR.get-field f_STANDARD _eventTypeFactory))
            (begin
            (jreturn (GDStandardEvent.jnew_2 _type _jsonObject)))
            (when (eq? _type (JR.get-field f_WHILE _eventTypeFactory))
            (begin
            (jreturn (GDWhileEvent.jnew_2 _type _jsonObject)))))))))))
        (jreturn (GDEvent.jstatic_NULL_GDEVENT)))))))
(define (GDEventFactory.jclassValue) GDEventFactory%)
(JR.registerType "GDEventFactory" GDEventFactory%)

(define GDEventFactory.jcell_instance 'jnone)
(define (GDEventFactory.jstatic_instance)
  (when (eq? GDEventFactory.jcell_instance 'jnone) (set! GDEventFactory.jcell_instance (GDEventFactory.jnew_0)))
  GDEventFactory.jcell_instance)
(define (GDEventFactory.jsetstatic_instance value) (set! GDEventFactory.jcell_instance value))

(define (GDEventFactory.jinit_0 this)
  (void))
(define (GDEventFactory.jnew_0)
  (define this (new GDEventFactory% [jclass "GDEventFactory"]))
  (GDEventFactory.jinit_0 this)
  this)

(define (GDEventFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDEventFactory.jstatic_instance)))))



