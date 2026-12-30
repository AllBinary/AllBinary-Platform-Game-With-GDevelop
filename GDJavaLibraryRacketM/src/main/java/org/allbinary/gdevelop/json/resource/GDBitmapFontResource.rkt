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
(provide (all-defined-out))
(provide (all-from-out "./GDResource.rkt"))

(define GDBitmapFontResource%
  (class GDResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.resource.GDBitmapFontResource")))
(define (GDBitmapFontResource.jclassValue) GDBitmapFontResource%)
(JR.registerType "GDBitmapFontResource" GDBitmapFontResource%)

(JR.registerClass! GDBitmapFontResource% GDResource% #f)

(define (GDBitmapFontResource.jinit_2 this _kind _jsonObject)
  (GDResource.jinit_2 this _kind _jsonObject)
    (let ()
      (let/ec jreturn
        (void))))
(define (GDBitmapFontResource.jnew_2 _kind _jsonObject)
  (JR.clinitChain GDResource%)
  (define this (new GDBitmapFontResource% [jclass "GDBitmapFontResource"]))
  (GDBitmapFontResource.jinit_2 this _kind _jsonObject)
  this)



