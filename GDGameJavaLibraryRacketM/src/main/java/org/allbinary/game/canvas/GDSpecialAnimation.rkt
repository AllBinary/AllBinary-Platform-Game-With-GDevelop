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
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

(define GDSpecialAnimation%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDSpecialAnimation")
    (define/public (jm_getGlobals_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (GDSpecialAnimation.jclassValue) GDSpecialAnimation%)
(JR.registerType "GDSpecialAnimation" GDSpecialAnimation%)

(JR.registerClass! GDSpecialAnimation% SpecialAnimation% #f)

(define (GDSpecialAnimation.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (GDSpecialAnimation.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GDSpecialAnimation% [jclass "GDSpecialAnimation"]))
  (GDSpecialAnimation.jinit_0 this)
  this)



