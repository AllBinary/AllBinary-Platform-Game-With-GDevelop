#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.behavior

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDBehavior%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.behavior.GDBehavior")
    (define/public (jm_process_3 _gameLayerList _index _graphics)
    (let ()
      (let/ec jreturn
        (jreturn #f))))))
(define (GDBehavior.jclassValue) GDBehavior%)
(JR.registerType "GDBehavior" GDBehavior%)

(define (GDBehavior.jinit_0 this)
  (void))
(define (GDBehavior.jnew_0)
  (define this (new GDBehavior% [jclass "GDBehavior"]))
  (GDBehavior.jinit_0 this)
  this)



