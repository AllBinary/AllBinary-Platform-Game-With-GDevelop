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
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/json/JSONObject.rkt" (JSONObject.jstatic_NULL_JSONOBJECT)])
(provide (all-defined-out))

(define GDEvent%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.GDEvent")
    (field [f_type JR.null])))
(define (GDEvent.jclassValue) GDEvent%)
(JR.registerType "GDEvent" GDEvent%)

(define GDEvent.jcell_NULL_GDEVENT 'jnone)
(define (GDEvent.jstatic_NULL_GDEVENT)
  (when (eq? GDEvent.jcell_NULL_GDEVENT 'jnone) (set! GDEvent.jcell_NULL_GDEVENT (GDEvent.jnew_2 (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)) (JSONObject.jstatic_NULL_JSONOBJECT))))
  GDEvent.jcell_NULL_GDEVENT)
(define (GDEvent.jsetstatic_NULL_GDEVENT value) (set! GDEvent.jcell_NULL_GDEVENT value))

(define (GDEvent.jinit_2 this _type _jsonObject)
    
    (let ([_gdProjectStrings JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_type this _type))))
(define (GDEvent.jnew_2 _type _jsonObject)
  (define this (new GDEvent% [jclass "GDEvent"]))
  (GDEvent.jinit_2 this _type _jsonObject)
  this)



