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

(define GDEditorSettings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDEditorSettings")))
(define (GDEditorSettings.jclassValue) GDEditorSettings%)
(JR.registerType "GDEditorSettings" GDEditorSettings%)

(define (GDEditorSettings.jinit_1 this _jsonObject)
    (let ()
      (let/ec jreturn (void))))
(define (GDEditorSettings.jnew_1 _jsonObject)
  (define this (new GDEditorSettings% [jclass "GDEditorSettings"]))
  (GDEditorSettings.jinit_1 this _jsonObject)
  this)



