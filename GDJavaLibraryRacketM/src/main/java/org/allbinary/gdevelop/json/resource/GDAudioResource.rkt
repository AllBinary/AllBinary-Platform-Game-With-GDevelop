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

(define GDAudioResource%
  (class GDResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.resource.GDAudioResource")
    (field [f_preloadAsSound #f])
    (field [f_preloadAsMusic #f])))
(define (GDAudioResource.jclassValue) GDAudioResource%)
(JR.registerType "GDAudioResource" GDAudioResource%)

(JR.registerClass! GDAudioResource% GDResource% #f)

(define (GDAudioResource.jinit_2 this _kind _jsonObject)
  (GDResource.jinit_2 this _kind _jsonObject)
    
    
    (let ([_gdProjectStrings JR.null])
      (let/ec jreturn
        (void)
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_preloadAsSound this (and (JR.send _jsonObject jm_has_1 (JR.get-field f_PRELOAD_AS_SOUND _gdProjectStrings)) (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_PRELOAD_AS_SOUND _gdProjectStrings))))
        (JR.set-field! f_preloadAsMusic this (and (JR.send _jsonObject jm_has_1 (JR.get-field f_PRELOAD_AS_MUSIC _gdProjectStrings)) (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_PRELOAD_AS_MUSIC _gdProjectStrings)))))))
(define (GDAudioResource.jnew_2 _kind _jsonObject)
  (JR.clinitChain GDResource%)
  (define this (new GDAudioResource% [jclass "GDAudioResource"]))
  (GDAudioResource.jinit_2 this _kind _jsonObject)
  this)



