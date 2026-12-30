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
(lazy-require ["./GDSoftJoystickAnimationBehavior.rkt" (GDSoftJoystickAnimationBehavior.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDAnimationBehaviorBaseFactory.rkt"))

(define GDSoftJoystickAnimationBehaviorBaseFactory%
  (class GDAnimationBehaviorBaseFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory")
    (define/override (jm_create_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDSoftJoystickAnimationBehavior.jnew_0)))))))
(define (GDSoftJoystickAnimationBehaviorBaseFactory.jclassValue) GDSoftJoystickAnimationBehaviorBaseFactory%)
(JR.registerType "GDSoftJoystickAnimationBehaviorBaseFactory" GDSoftJoystickAnimationBehaviorBaseFactory%)

(JR.registerClass! GDSoftJoystickAnimationBehaviorBaseFactory% GDAnimationBehaviorBaseFactory% #f)

(define GDSoftJoystickAnimationBehaviorBaseFactory.jcell_instance 'jnone)
(define (GDSoftJoystickAnimationBehaviorBaseFactory.jstatic_instance)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
  (when (eq? GDSoftJoystickAnimationBehaviorBaseFactory.jcell_instance 'jnone) (set! GDSoftJoystickAnimationBehaviorBaseFactory.jcell_instance (GDSoftJoystickAnimationBehaviorBaseFactory.jnew_0)))
  GDSoftJoystickAnimationBehaviorBaseFactory.jcell_instance)
(define (GDSoftJoystickAnimationBehaviorBaseFactory.jsetstatic_instance value)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%) (set! GDSoftJoystickAnimationBehaviorBaseFactory.jcell_instance value))

(define (GDSoftJoystickAnimationBehaviorBaseFactory.jinit_0 this)
  (GDAnimationBehaviorBaseFactory.jinit_0 this)
  (void))
(define (GDSoftJoystickAnimationBehaviorBaseFactory.jnew_0)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
  (define this (new GDSoftJoystickAnimationBehaviorBaseFactory% [jclass "GDSoftJoystickAnimationBehaviorBaseFactory"]))
  (GDSoftJoystickAnimationBehaviorBaseFactory.jinit_0 this)
  this)

(define (GDSoftJoystickAnimationBehaviorBaseFactory.jm_getInstance_0)
  (JR.clinitChain GDAnimationBehaviorBaseFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (GDSoftJoystickAnimationBehaviorBaseFactory.jstatic_instance)))))



