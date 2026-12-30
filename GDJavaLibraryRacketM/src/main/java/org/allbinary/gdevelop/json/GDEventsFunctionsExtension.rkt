#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDEventsFunctionsExtension%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDEventsFunctionsExtension")))
(define (GDEventsFunctionsExtension.jclassValue) GDEventsFunctionsExtension%)
(JR.registerType "GDEventsFunctionsExtension" GDEventsFunctionsExtension%)

(define (GDEventsFunctionsExtension.jinit_0 this)
  (void))
(define (GDEventsFunctionsExtension.jnew_0)
  (define this (new GDEventsFunctionsExtension% [jclass "GDEventsFunctionsExtension"]))
  (GDEventsFunctionsExtension.jinit_0 this)
  this)



