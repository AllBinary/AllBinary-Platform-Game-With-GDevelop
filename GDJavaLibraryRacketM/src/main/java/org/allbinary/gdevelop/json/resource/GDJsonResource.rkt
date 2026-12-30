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

(define GDJsonResource%
  (class GDResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.resource.GDJsonResource")
    (field [f_disablePreload #f])))
(define (GDJsonResource.jclassValue) GDJsonResource%)
(JR.registerType "GDJsonResource" GDJsonResource%)

(JR.registerClass! GDJsonResource% GDResource% #f)

(define (GDJsonResource.jinit_2 this _kind _jsonObject)
  (GDResource.jinit_2 this _kind _jsonObject)
    
    (let ([_gdProjectStrings JR.null])
      (let/ec jreturn
        (void)
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_disablePreload this (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_DISABLE_PRELOAD _gdProjectStrings))))))
(define (GDJsonResource.jnew_2 _kind _jsonObject)
  (JR.clinitChain GDResource%)
  (define this (new GDJsonResource% [jclass "GDJsonResource"]))
  (GDJsonResource.jinit_2 this _kind _jsonObject)
  this)



