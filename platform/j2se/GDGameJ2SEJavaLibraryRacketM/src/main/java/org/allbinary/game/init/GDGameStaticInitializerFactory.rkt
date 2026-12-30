#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.game.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./BasicBuildGameInitializerFactory.rkt")
(lazy-require ["../../../../org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.rkt" (GDGameJ2MEEarlyResourceInitialization.jnew_0)])
(lazy-require ["./J2MEGDGameStaticInitializer.rkt" (J2MEGDGameStaticInitializer.jnew_2)])
(lazy-require ["./GDGameResourceInitialization.rkt" (GDGameResourceInitialization.jnew_0)])
(lazy-require ["./GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.rkt" (GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.jnew_0)])
(lazy-require ["./GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.rkt" (GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasicBuildGameInitializerFactory.rkt"))

(define GDGameStaticInitializerFactory%
  (class BasicBuildGameInitializerFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.GDGameStaticInitializerFactory")
    (define/override (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameStaticInitializerFactory.jstatic_STATIC)))))))
(define (GDGameStaticInitializerFactory.jclassValue) GDGameStaticInitializerFactory%)
(JR.registerType "GDGameStaticInitializerFactory" GDGameStaticInitializerFactory%)

(JR.registerClass! GDGameStaticInitializerFactory% BasicBuildGameInitializerFactory% #f)

(define GDGameStaticInitializerFactory.jcell_STATIC 'jnone)
(define (GDGameStaticInitializerFactory.jstatic_STATIC)
  (JR.clinitChain BasicBuildGameInitializerFactory%)
  (when (eq? GDGameStaticInitializerFactory.jcell_STATIC 'jnone) (set! GDGameStaticInitializerFactory.jcell_STATIC (J2MEGDGameStaticInitializer.jnew_2 (vector (GDGameJ2MEEarlyResourceInitialization.jnew_0) (GDGameResourceInitialization.jnew_0) (GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.jnew_0) (GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.jnew_0)) 15)))
  GDGameStaticInitializerFactory.jcell_STATIC)
(define (GDGameStaticInitializerFactory.jsetstatic_STATIC value)
  (JR.clinitChain BasicBuildGameInitializerFactory%) (set! GDGameStaticInitializerFactory.jcell_STATIC value))

(define (GDGameStaticInitializerFactory.jinit_0 this)
  (BasicBuildGameInitializerFactory.jinit_0 this)
  (void))
(define (GDGameStaticInitializerFactory.jnew_0)
  (JR.clinitChain BasicBuildGameInitializerFactory%)
  (define this (new GDGameStaticInitializerFactory% [jclass "GDGameStaticInitializerFactory"]))
  (GDGameStaticInitializerFactory.jinit_0 this)
  this)



