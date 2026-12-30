#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.layer.special

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./TempMovementBehavior.rkt")
(provide (all-defined-out))
(provide (all-from-out "./TempMovementBehavior.rkt"))

(define TempMapMovementBehavior%
  (class TempMovementBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.TempMapMovementBehavior")))
(define (TempMapMovementBehavior.jclassValue) TempMapMovementBehavior%)
(JR.registerType "TempMapMovementBehavior" TempMapMovementBehavior%)

(JR.registerClass! TempMapMovementBehavior% TempMovementBehavior% #f)

(define TempMapMovementBehavior.jcell_instance 'jnone)
(define (TempMapMovementBehavior.jstatic_instance)
  (JR.clinitChain TempMovementBehavior%)
  (when (eq? TempMapMovementBehavior.jcell_instance 'jnone) (set! TempMapMovementBehavior.jcell_instance (TempMapMovementBehavior.jnew_0)))
  TempMapMovementBehavior.jcell_instance)
(define (TempMapMovementBehavior.jsetstatic_instance value)
  (JR.clinitChain TempMovementBehavior%) (set! TempMapMovementBehavior.jcell_instance value))

(define (TempMapMovementBehavior.jinit_0 this)
  (TempMovementBehavior.jinit_0 this)
  (void))
(define (TempMapMovementBehavior.jnew_0)
  (JR.clinitChain TempMovementBehavior%)
  (define this (new TempMapMovementBehavior% [jclass "TempMapMovementBehavior"]))
  (TempMapMovementBehavior.jinit_0 this)
  this)

(define (TempMapMovementBehavior.jm_getInstance_0)
  (JR.clinitChain TempMovementBehavior%)
    (let ()
      (let/ec jreturn
        (jreturn (TempMapMovementBehavior.jstatic_instance)))))



