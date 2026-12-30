#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./GDResource.rkt")
(lazy-require ["../../../../../org/allbinary/gdevelop/json/GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDResource.rkt"))

(define GDImageResource%
  (class GDResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.resource.GDImageResource")
    (field [f_smooth #f])))
(define (GDImageResource.jclassValue) GDImageResource%)
(JR.registerType "GDImageResource" GDImageResource%)

(JR.registerClass! GDImageResource% GDResource% #f)

(define (GDImageResource.jinit_2 this _kind _jsonObject)
  (GDResource.jinit_2 this _kind _jsonObject)
    
    (let ([_gdProjectStrings JR.null])
      (let/ec jreturn
        (void)
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_smooth this (JR.send _jsonObject jm_optBoolean_2 (JR.get-field f_SMOOTHED _gdProjectStrings) #f)))))
(define (GDImageResource.jnew_2 _kind _jsonObject)
  (JR.clinitChain GDResource%)
  (define this (new GDImageResource% [jclass "GDImageResource"]))
  (GDImageResource.jinit_2 this _kind _jsonObject)
  this)



