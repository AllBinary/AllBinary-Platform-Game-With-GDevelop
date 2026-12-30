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

(define GDSourceFile%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDSourceFile")))
(define (GDSourceFile.jclassValue) GDSourceFile%)
(JR.registerType "GDSourceFile" GDSourceFile%)

(define (GDSourceFile.jinit_0 this)
  (void))
(define (GDSourceFile.jnew_0)
  (define this (new GDSourceFile% [jclass "GDSourceFile"]))
  (GDSourceFile.jinit_0 this)
  this)



