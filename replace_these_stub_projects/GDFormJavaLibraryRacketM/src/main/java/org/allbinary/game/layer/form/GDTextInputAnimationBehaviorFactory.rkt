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
(lazy-require ["./GDTextInputAnimationBehavior.rkt" (GDTextInputAnimationBehavior.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.rkt"))

(define GDTextInputAnimationBehaviorFactory%
  (class GDAnimationBehaviorBaseFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory")
    (define/override (jm_create_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDTextInputAnimationBehavior.jnew_0)))))))
(define (GDTextInputAnimationBehaviorFactory.jclassValue) GDTextInputAnimationBehaviorFactory%)
(JR.registerType "GDTextInputAnimationBehaviorFactory" GDTextInputAnimationBehaviorFactory%)

(JR.registerClass! GDTextInputAnimationBehaviorFactory% GDAnimationBehaviorBaseFactory% #f)

(define GDTextInputAnimationBehaviorFactory.jcell_instance 'jnone)
(define (GDTextInputAnimationBehaviorFactory.jstatic_instance)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
  (when (eq? GDTextInputAnimationBehaviorFactory.jcell_instance 'jnone) (set! GDTextInputAnimationBehaviorFactory.jcell_instance (GDTextInputAnimationBehaviorFactory.jnew_0)))
  GDTextInputAnimationBehaviorFactory.jcell_instance)
(define (GDTextInputAnimationBehaviorFactory.jsetstatic_instance value)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%) (set! GDTextInputAnimationBehaviorFactory.jcell_instance value))

(define (GDTextInputAnimationBehaviorFactory.jinit_0 this)
  (GDAnimationBehaviorBaseFactory.jinit_0 this)
  (void))
(define (GDTextInputAnimationBehaviorFactory.jnew_0)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
  (define this (new GDTextInputAnimationBehaviorFactory% [jclass "GDTextInputAnimationBehaviorFactory"]))
  (GDTextInputAnimationBehaviorFactory.jinit_0 this)
  this)

(define (GDTextInputAnimationBehaviorFactory.jm_getInstance_0)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (GDTextInputAnimationBehaviorFactory.jstatic_instance)))))



