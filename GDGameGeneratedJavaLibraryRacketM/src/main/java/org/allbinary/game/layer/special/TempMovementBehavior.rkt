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
(provide (all-defined-out))

(define TempMovementBehavior%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.TempMovementBehavior")))
(define (TempMovementBehavior.jclassValue) TempMovementBehavior%)
(JR.registerType "TempMovementBehavior" TempMovementBehavior%)

(define TempMovementBehavior.jcell_NULL_TEMP_MOVEMENT_BEHAVIOR 'jnone)
(define (TempMovementBehavior.jstatic_NULL_TEMP_MOVEMENT_BEHAVIOR)
  (when (eq? TempMovementBehavior.jcell_NULL_TEMP_MOVEMENT_BEHAVIOR 'jnone) (set! TempMovementBehavior.jcell_NULL_TEMP_MOVEMENT_BEHAVIOR (TempMovementBehavior.jnew_0)))
  TempMovementBehavior.jcell_NULL_TEMP_MOVEMENT_BEHAVIOR)
(define (TempMovementBehavior.jsetstatic_NULL_TEMP_MOVEMENT_BEHAVIOR value) (set! TempMovementBehavior.jcell_NULL_TEMP_MOVEMENT_BEHAVIOR value))

(define (TempMovementBehavior.jinit_0 this)
  (void))
(define (TempMovementBehavior.jnew_0)
  (define this (new TempMovementBehavior% [jclass "TempMovementBehavior"]))
  (TempMovementBehavior.jinit_0 this)
  this)



