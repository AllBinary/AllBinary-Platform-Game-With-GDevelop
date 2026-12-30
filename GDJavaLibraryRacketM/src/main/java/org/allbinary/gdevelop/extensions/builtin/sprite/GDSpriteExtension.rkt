#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.sprite

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDSpriteExtension%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteExtension")))
(define (GDSpriteExtension.jclassValue) GDSpriteExtension%)
(JR.registerType "GDSpriteExtension" GDSpriteExtension%)

(define (GDSpriteExtension.jinit_0 this)
  (void))
(define (GDSpriteExtension.jnew_0)
  (define this (new GDSpriteExtension% [jclass "GDSpriteExtension"]))
  (GDSpriteExtension.jinit_0 this)
  this)



