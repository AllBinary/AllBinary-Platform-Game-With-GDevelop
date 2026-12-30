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

(define GDObjectGroups%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDObjectGroups")))
(define (GDObjectGroups.jclassValue) GDObjectGroups%)
(JR.registerType "GDObjectGroups" GDObjectGroups%)

(define (GDObjectGroups.jinit_0 this)
  (void))
(define (GDObjectGroups.jnew_0)
  (define this (new GDObjectGroups% [jclass "GDObjectGroups"]))
  (GDObjectGroups.jinit_0 this)
  this)



