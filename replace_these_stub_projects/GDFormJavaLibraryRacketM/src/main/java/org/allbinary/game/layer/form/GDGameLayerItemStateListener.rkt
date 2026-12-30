#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDGameLayerItemStateListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.form.GDGameLayerItemStateListener")
    (define/public (jm_itemStateChanged_1 _gameLayerAsItem)
      (raise (JR.newException "AbstractMethodError" "itemStateChanged")))))
(define (GDGameLayerItemStateListener.jclassValue) GDGameLayerItemStateListener%)
(JR.registerType "GDGameLayerItemStateListener" GDGameLayerItemStateListener%)

(define (GDGameLayerItemStateListener.jinit_0 this)
  (void))
(define (GDGameLayerItemStateListener.jnew_0)
  (define this (new GDGameLayerItemStateListener% [jclass "GDGameLayerItemStateListener"]))
  (GDGameLayerItemStateListener.jinit_0 this)
  this)



