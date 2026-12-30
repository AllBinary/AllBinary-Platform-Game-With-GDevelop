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
(lazy-require ["./GDIndividualAnimationBehavior.rkt" (GDIndividualAnimationBehavior.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDAnimationBehaviorBaseFactory.rkt"))

(define GDIndividualAnimationBehaviorFactory%
  (class GDAnimationBehaviorBaseFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory")
    (define/override (jm_create_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDIndividualAnimationBehavior.jnew_0)))))))
(define (GDIndividualAnimationBehaviorFactory.jclassValue) GDIndividualAnimationBehaviorFactory%)
(JR.registerType "GDIndividualAnimationBehaviorFactory" GDIndividualAnimationBehaviorFactory%)

(JR.registerClass! GDIndividualAnimationBehaviorFactory% GDAnimationBehaviorBaseFactory% #f)

(define GDIndividualAnimationBehaviorFactory.jcell_instance 'jnone)
(define (GDIndividualAnimationBehaviorFactory.jstatic_instance)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
  (when (eq? GDIndividualAnimationBehaviorFactory.jcell_instance 'jnone) (set! GDIndividualAnimationBehaviorFactory.jcell_instance (GDIndividualAnimationBehaviorFactory.jnew_0)))
  GDIndividualAnimationBehaviorFactory.jcell_instance)
(define (GDIndividualAnimationBehaviorFactory.jsetstatic_instance value)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%) (set! GDIndividualAnimationBehaviorFactory.jcell_instance value))

(define (GDIndividualAnimationBehaviorFactory.jinit_0 this)
  (GDAnimationBehaviorBaseFactory.jinit_0 this)
  (void))
(define (GDIndividualAnimationBehaviorFactory.jnew_0)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
  (define this (new GDIndividualAnimationBehaviorFactory% [jclass "GDIndividualAnimationBehaviorFactory"]))
  (GDIndividualAnimationBehaviorFactory.jinit_0 this)
  this)

(define (GDIndividualAnimationBehaviorFactory.jm_getInstance_0)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (GDIndividualAnimationBehaviorFactory.jstatic_instance)))))



