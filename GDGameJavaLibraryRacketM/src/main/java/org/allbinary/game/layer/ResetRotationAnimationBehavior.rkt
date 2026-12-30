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
  "../../../../allbinary_java.rkt"
  "./ResetAnimationBehavior.rkt")
(lazy-require ["../../../../org/allbinary/math/FrameUtil.rkt" (FrameUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ResetAnimationBehavior.rkt"))

(define ResetRotationAnimationBehavior%
  (class ResetAnimationBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.ResetRotationAnimationBehavior")
    (field [f_frameUtil JR.null])
    (define/override (jm_resetAnimation_2 _indexedAnimationInterfaceArray _animationIndex)
    (let ()
      (let/ec jreturn
        (JR.send (vector-ref _indexedAnimationInterfaceArray _animationIndex) jm_setFrame_1 (JR.send (JR.get-field f_frameUtil this) jm_getFrameForAngle_2 (JR.castIntegral 'SHORT 0) 1)))))))
(define (ResetRotationAnimationBehavior.jclassValue) ResetRotationAnimationBehavior%)
(JR.registerType "ResetRotationAnimationBehavior" ResetRotationAnimationBehavior%)

(JR.registerClass! ResetRotationAnimationBehavior% ResetAnimationBehavior% #f)

(define ResetRotationAnimationBehavior.jcell_instance 'jnone)
(define (ResetRotationAnimationBehavior.jstatic_instance)
  (JR.clinitChain ResetAnimationBehavior%)
  (when (eq? ResetRotationAnimationBehavior.jcell_instance 'jnone) (set! ResetRotationAnimationBehavior.jcell_instance (ResetRotationAnimationBehavior.jnew_0)))
  ResetRotationAnimationBehavior.jcell_instance)
(define (ResetRotationAnimationBehavior.jsetstatic_instance value)
  (JR.clinitChain ResetAnimationBehavior%) (set! ResetRotationAnimationBehavior.jcell_instance value))

(define (ResetRotationAnimationBehavior.jinit_0 this)
  (ResetAnimationBehavior.jinit_0 this)
    (set-field! f_frameUtil this (FrameUtil.jm_getInstance_0))
  (void))
(define (ResetRotationAnimationBehavior.jnew_0)
  (JR.clinitChain ResetAnimationBehavior%)
  (define this (new ResetRotationAnimationBehavior% [jclass "ResetRotationAnimationBehavior"]))
  (ResetRotationAnimationBehavior.jinit_0 this)
  this)

(define (ResetRotationAnimationBehavior.jm_getInstance_0)
  (JR.clinitChain ResetAnimationBehavior%)
    (let ()
      (let/ec jreturn
        (jreturn (ResetRotationAnimationBehavior.jstatic_instance)))))



