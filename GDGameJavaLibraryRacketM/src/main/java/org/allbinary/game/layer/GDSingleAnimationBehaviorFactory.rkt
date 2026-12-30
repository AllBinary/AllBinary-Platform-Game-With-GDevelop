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
  "./GDAnimationBehaviorBaseFactory.rkt")
(lazy-require ["./GDSingleAnimationBehavior.rkt" (GDSingleAnimationBehavior.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDAnimationBehaviorBaseFactory.rkt"))

(define GDSingleAnimationBehaviorFactory%
  (class GDAnimationBehaviorBaseFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDSingleAnimationBehaviorFactory")
    (define/override (jm_create_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDSingleAnimationBehavior.jnew_0)))))))
(define (GDSingleAnimationBehaviorFactory.jclassValue) GDSingleAnimationBehaviorFactory%)
(JR.registerType "GDSingleAnimationBehaviorFactory" GDSingleAnimationBehaviorFactory%)

(JR.registerClass! GDSingleAnimationBehaviorFactory% GDAnimationBehaviorBaseFactory% #f)

(define GDSingleAnimationBehaviorFactory.jcell_instance 'jnone)
(define (GDSingleAnimationBehaviorFactory.jstatic_instance)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
  (when (eq? GDSingleAnimationBehaviorFactory.jcell_instance 'jnone) (set! GDSingleAnimationBehaviorFactory.jcell_instance (GDSingleAnimationBehaviorFactory.jnew_0)))
  GDSingleAnimationBehaviorFactory.jcell_instance)
(define (GDSingleAnimationBehaviorFactory.jsetstatic_instance value)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%) (set! GDSingleAnimationBehaviorFactory.jcell_instance value))

(define (GDSingleAnimationBehaviorFactory.jinit_0 this)
  (GDAnimationBehaviorBaseFactory.jinit_0 this)
  (void))
(define (GDSingleAnimationBehaviorFactory.jnew_0)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
  (define this (new GDSingleAnimationBehaviorFactory% [jclass "GDSingleAnimationBehaviorFactory"]))
  (GDSingleAnimationBehaviorFactory.jinit_0 this)
  this)

(define (GDSingleAnimationBehaviorFactory.jm_getInstance_0)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (GDSingleAnimationBehaviorFactory.jstatic_instance)))))



