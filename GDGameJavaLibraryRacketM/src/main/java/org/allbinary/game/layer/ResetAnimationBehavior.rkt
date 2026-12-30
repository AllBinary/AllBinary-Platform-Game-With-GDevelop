#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ResetAnimationBehavior%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.ResetAnimationBehavior")
    (define/public (jm_resetAnimation_2 _indexedAnimationInterfaceArray _animationIndex)
    (let ()
      (let/ec jreturn
        (JR.send (vector-ref _indexedAnimationInterfaceArray _animationIndex) jm_setFrame_1 0))))))
(define (ResetAnimationBehavior.jclassValue) ResetAnimationBehavior%)
(JR.registerType "ResetAnimationBehavior" ResetAnimationBehavior%)

(define ResetAnimationBehavior.jcell_instance 'jnone)
(define (ResetAnimationBehavior.jstatic_instance)
  (when (eq? ResetAnimationBehavior.jcell_instance 'jnone) (set! ResetAnimationBehavior.jcell_instance (ResetAnimationBehavior.jnew_0)))
  ResetAnimationBehavior.jcell_instance)
(define (ResetAnimationBehavior.jsetstatic_instance value) (set! ResetAnimationBehavior.jcell_instance value))

(define (ResetAnimationBehavior.jinit_0 this)
  (void))
(define (ResetAnimationBehavior.jnew_0)
  (define this (new ResetAnimationBehavior% [jclass "ResetAnimationBehavior"]))
  (ResetAnimationBehavior.jinit_0 this)
  this)

(define (ResetAnimationBehavior.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ResetAnimationBehavior.jstatic_instance)))))



