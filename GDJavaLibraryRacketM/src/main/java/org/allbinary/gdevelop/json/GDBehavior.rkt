#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define GDBehavior%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDBehavior")
    (field [f_name JR.null])
    (field [f_type JR.null])
    (field [f_jsonObject JR.null])))
(define (GDBehavior.jclassValue) GDBehavior%)
(JR.registerType "GDBehavior" GDBehavior%)

(define (GDBehavior.jinit_1 this _jsonObject)
    
    
    
    (let ([_gdProjectStrings JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_type this (JR.send _jsonObject jm_getString_1 (JR.get-field f_TYPE _gdProjectStrings)))
        (JR.set-field! f_name this (JR.send _jsonObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)))
        (JR.set-field! f_jsonObject this _jsonObject))))
(define (GDBehavior.jnew_1 _jsonObject)
  (define this (new GDBehavior% [jclass "GDBehavior"]))
  (GDBehavior.jinit_1 this _jsonObject)
  this)



