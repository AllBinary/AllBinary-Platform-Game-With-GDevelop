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
  "../../../../../allbinary_java.rkt")
(lazy-require ["./TempMovementBehavior.rkt" (TempMovementBehavior.jstatic_NULL_TEMP_MOVEMENT_BEHAVIOR)])
(provide (all-defined-out))

(define TempMovementBehaviorFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.TempMovementBehaviorFactory")
    (field [f_movementBehavior JR.null])))
(define (TempMovementBehaviorFactory.jclassValue) TempMovementBehaviorFactory%)
(JR.registerType "TempMovementBehaviorFactory" TempMovementBehaviorFactory%)

(define TempMovementBehaviorFactory.jcell_instance 'jnone)
(define (TempMovementBehaviorFactory.jstatic_instance)
  (when (eq? TempMovementBehaviorFactory.jcell_instance 'jnone) (set! TempMovementBehaviorFactory.jcell_instance (TempMovementBehaviorFactory.jnew_0)))
  TempMovementBehaviorFactory.jcell_instance)
(define (TempMovementBehaviorFactory.jsetstatic_instance value) (set! TempMovementBehaviorFactory.jcell_instance value))

(define (TempMovementBehaviorFactory.jinit_0 this)
    (set-field! f_movementBehavior this (TempMovementBehavior.jstatic_NULL_TEMP_MOVEMENT_BEHAVIOR))
  (void))
(define (TempMovementBehaviorFactory.jnew_0)
  (define this (new TempMovementBehaviorFactory% [jclass "TempMovementBehaviorFactory"]))
  (TempMovementBehaviorFactory.jinit_0 this)
  this)

(define (TempMovementBehaviorFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TempMovementBehaviorFactory.jstatic_instance)))))



