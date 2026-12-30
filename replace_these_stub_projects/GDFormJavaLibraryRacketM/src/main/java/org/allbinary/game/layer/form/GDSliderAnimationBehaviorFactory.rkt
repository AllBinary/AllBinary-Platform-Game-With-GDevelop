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
;; package org.allbinary.game.layer.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.rkt")
(lazy-require ["./GDSliderAnimationBehavior.rkt" (GDSliderAnimationBehavior.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.rkt"))

(define GDSliderAnimationBehaviorFactory%
  (class GDAnimationBehaviorBaseFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory")
    (define/override (jm_create_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDSliderAnimationBehavior.jnew_0)))))))
(define (GDSliderAnimationBehaviorFactory.jclassValue) GDSliderAnimationBehaviorFactory%)
(JR.registerType "GDSliderAnimationBehaviorFactory" GDSliderAnimationBehaviorFactory%)

(JR.registerClass! GDSliderAnimationBehaviorFactory% GDAnimationBehaviorBaseFactory% #f)

(define GDSliderAnimationBehaviorFactory.jcell_instance 'jnone)
(define (GDSliderAnimationBehaviorFactory.jstatic_instance)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
  (when (eq? GDSliderAnimationBehaviorFactory.jcell_instance 'jnone) (set! GDSliderAnimationBehaviorFactory.jcell_instance (GDSliderAnimationBehaviorFactory.jnew_0)))
  GDSliderAnimationBehaviorFactory.jcell_instance)
(define (GDSliderAnimationBehaviorFactory.jsetstatic_instance value)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%) (set! GDSliderAnimationBehaviorFactory.jcell_instance value))

(define (GDSliderAnimationBehaviorFactory.jinit_0 this)
  (GDAnimationBehaviorBaseFactory.jinit_0 this)
  (void))
(define (GDSliderAnimationBehaviorFactory.jnew_0)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
  (define this (new GDSliderAnimationBehaviorFactory% [jclass "GDSliderAnimationBehaviorFactory"]))
  (GDSliderAnimationBehaviorFactory.jinit_0 this)
  this)

(define (GDSliderAnimationBehaviorFactory.jm_getInstance_0)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (GDSliderAnimationBehaviorFactory.jstatic_instance)))))



