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
(lazy-require ["./GDAnimationBehaviorBase.rkt" (GDAnimationBehaviorBase.jm_getInstance_0)])
(provide (all-defined-out))

(define GDAnimationBehaviorBaseFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDAnimationBehaviorBaseFactory")
    (define/public (jm_create_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDAnimationBehaviorBase.jm_getInstance_0)))))))
(define (GDAnimationBehaviorBaseFactory.jclassValue) GDAnimationBehaviorBaseFactory%)
(JR.registerType "GDAnimationBehaviorBaseFactory" GDAnimationBehaviorBaseFactory%)

(define GDAnimationBehaviorBaseFactory.jcell_instance 'jnone)
(define (GDAnimationBehaviorBaseFactory.jstatic_instance)
  (when (eq? GDAnimationBehaviorBaseFactory.jcell_instance 'jnone) (set! GDAnimationBehaviorBaseFactory.jcell_instance (GDAnimationBehaviorBaseFactory.jnew_0)))
  GDAnimationBehaviorBaseFactory.jcell_instance)
(define (GDAnimationBehaviorBaseFactory.jsetstatic_instance value) (set! GDAnimationBehaviorBaseFactory.jcell_instance value))

(define (GDAnimationBehaviorBaseFactory.jinit_0 this)
  (void))
(define (GDAnimationBehaviorBaseFactory.jnew_0)
  (define this (new GDAnimationBehaviorBaseFactory% [jclass "GDAnimationBehaviorBaseFactory"]))
  (GDAnimationBehaviorBaseFactory.jinit_0 this)
  this)

(define (GDAnimationBehaviorBaseFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDAnimationBehaviorBaseFactory.jstatic_instance)))))



