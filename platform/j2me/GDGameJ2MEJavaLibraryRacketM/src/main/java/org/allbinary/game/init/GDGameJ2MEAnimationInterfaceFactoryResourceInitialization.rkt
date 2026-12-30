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
  "../../../../org/allbinary/game/resource/ResourceInitialization.rkt")
(lazy-require ["../../../../org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.rkt" (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_1)])
(lazy-require ["../../../../org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.rkt" (GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0)])
(lazy-require ["../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.rkt" (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.rkt" (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS)])
(lazy-require ["../../../../org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.rkt" (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jm_createFactory_0)])
(lazy-require ["../../../../org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.rkt" (TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/resource/ResourceInitialization.rkt"))

(define GDGameJ2MEAnimationInterfaceFactoryResourceInitialization%
  (class ResourceInitialization%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryResourceInitialization")
    (define/override (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_add_1 (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jm_createFactory_0))
        (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_add_1 (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_1 (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS)))
        (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_add_1 (TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jnew_0))
        (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_add_1 (GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0)))))))
(define (GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.jclassValue) GDGameJ2MEAnimationInterfaceFactoryResourceInitialization%)
(JR.registerType "GDGameJ2MEAnimationInterfaceFactoryResourceInitialization" GDGameJ2MEAnimationInterfaceFactoryResourceInitialization%)

(JR.registerClass! GDGameJ2MEAnimationInterfaceFactoryResourceInitialization% ResourceInitialization% #f)

(define (GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.jinit_0 this)
  (ResourceInitialization.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.jnew_0)
  (JR.clinitChain ResourceInitialization%)
  (define this (new GDGameJ2MEAnimationInterfaceFactoryResourceInitialization% [jclass "GDGameJ2MEAnimationInterfaceFactoryResourceInitialization"]))
  (GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.jinit_0 this)
  this)



