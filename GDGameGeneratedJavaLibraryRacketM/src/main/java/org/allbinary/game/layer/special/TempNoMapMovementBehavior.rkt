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

(define TempNoMapMovementBehavior%
  (class TempMovementBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.TempNoMapMovementBehavior")))
(define (TempNoMapMovementBehavior.jclassValue) TempNoMapMovementBehavior%)
(JR.registerType "TempNoMapMovementBehavior" TempNoMapMovementBehavior%)

(JR.registerClass! TempNoMapMovementBehavior% TempMovementBehavior% #f)

(define TempNoMapMovementBehavior.jcell_instance 'jnone)
(define (TempNoMapMovementBehavior.jstatic_instance)
  (JR.clinitChain TempMovementBehavior%)
  (when (eq? TempNoMapMovementBehavior.jcell_instance 'jnone) (set! TempNoMapMovementBehavior.jcell_instance (TempNoMapMovementBehavior.jnew_0)))
  TempNoMapMovementBehavior.jcell_instance)
(define (TempNoMapMovementBehavior.jsetstatic_instance value)
  (JR.clinitChain TempMovementBehavior%) (set! TempNoMapMovementBehavior.jcell_instance value))

(define (TempNoMapMovementBehavior.jinit_0 this)
  (TempMovementBehavior.jinit_0 this)
  (void))
(define (TempNoMapMovementBehavior.jnew_0)
  (JR.clinitChain TempMovementBehavior%)
  (define this (new TempNoMapMovementBehavior% [jclass "TempNoMapMovementBehavior"]))
  (TempNoMapMovementBehavior.jinit_0 this)
  this)

(define (TempNoMapMovementBehavior.jm_getInstance_0)
  (JR.clinitChain TempMovementBehavior%)
    (let ()
      (let/ec jreturn
        (jreturn (TempNoMapMovementBehavior.jstatic_instance)))))



