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
(lazy-require ["./GDRotationBehavior.rkt" (GDRotationBehavior.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDAnimationBehaviorBaseFactory.rkt"))

(define GDRotationBehaviorFactory%
  (class GDAnimationBehaviorBaseFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDRotationBehaviorFactory")
    (define/override (jm_create_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDRotationBehavior.jnew_0)))))))
(define (GDRotationBehaviorFactory.jclassValue) GDRotationBehaviorFactory%)
(JR.registerType "GDRotationBehaviorFactory" GDRotationBehaviorFactory%)

(JR.registerClass! GDRotationBehaviorFactory% GDAnimationBehaviorBaseFactory% #f)

(define GDRotationBehaviorFactory.jcell_instance 'jnone)
(define (GDRotationBehaviorFactory.jstatic_instance)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
  (when (eq? GDRotationBehaviorFactory.jcell_instance 'jnone) (set! GDRotationBehaviorFactory.jcell_instance (GDRotationBehaviorFactory.jnew_0)))
  GDRotationBehaviorFactory.jcell_instance)
(define (GDRotationBehaviorFactory.jsetstatic_instance value)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%) (set! GDRotationBehaviorFactory.jcell_instance value))

(define (GDRotationBehaviorFactory.jinit_0 this)
  (GDAnimationBehaviorBaseFactory.jinit_0 this)
  (void))
(define (GDRotationBehaviorFactory.jnew_0)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
  (define this (new GDRotationBehaviorFactory% [jclass "GDRotationBehaviorFactory"]))
  (GDRotationBehaviorFactory.jinit_0 this)
  this)

(define (GDRotationBehaviorFactory.jm_getInstance_0)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (GDRotationBehaviorFactory.jstatic_instance)))))



