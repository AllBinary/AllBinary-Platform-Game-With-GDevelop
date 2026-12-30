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
  "../../../../org/allbinary/game/init/GDGameStaticInitializer.rkt")
(lazy-require ["../../../../org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.rkt" (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_1 GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jstatic_DEFAULT_IMAGE_ANIMATIONS)])
(lazy-require ["../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.rkt" (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/init/GDGameStaticInitializer.rkt"))

(define J2MEGDGameStaticInitializer%
  (class GDGameStaticInitializer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.J2MEGDGameStaticInitializer")
    (define/public (jm_initFeatureResources_0)
    (let ()
      (let/ec jreturn
        (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_add_1 (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_1 (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jstatic_DEFAULT_IMAGE_ANIMATIONS))))))))
(define (J2MEGDGameStaticInitializer.jclassValue) J2MEGDGameStaticInitializer%)
(JR.registerType "J2MEGDGameStaticInitializer" J2MEGDGameStaticInitializer%)

(JR.registerClass! J2MEGDGameStaticInitializer% GDGameStaticInitializer% #f)

(define (J2MEGDGameStaticInitializer.jinit_2 this _resourceInitializationArray _portion)
  (GDGameStaticInitializer.jinit_2 this _resourceInitializationArray _portion)
    (let ()
      (let/ec jreturn
        (void))))
(define (J2MEGDGameStaticInitializer.jnew_2 _resourceInitializationArray _portion)
  (JR.clinitChain GDGameStaticInitializer%)
  (define this (new J2MEGDGameStaticInitializer% [jclass "J2MEGDGameStaticInitializer"]))
  (J2MEGDGameStaticInitializer.jinit_2 this _resourceInitializationArray _portion)
  this)



