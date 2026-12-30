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
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.rkt")
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/opengles/OpenGLImageCacheFactory.rkt" (OpenGLImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory.rkt" (GraphicsFeatureFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory%
  (class GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory")
    (inherit/super jm_initImageCache_2)
    (define/override (jm_init_1 _level)
    (let ()
      (let/ec jreturn
        (super jm_initImageCache_2 (OpenGLImageCacheFactory.jm_getInstance_0) _level))))
    (define/override (jm_isFeature_0)
    (let ([_features JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (if (and (and (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0))) (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_TO_ARRAY_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0)))) (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0))))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))))
(define (GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jclassValue) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory%)
(JR.registerType "GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory" GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory%)

(JR.registerClass! GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory% GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory% #f)

(define (GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 this)
  (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_1 this "Early OpenGL Image Animations")
    (let ()
      (let/ec jreturn
        (void))))
(define (GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0)
  (JR.clinitChain GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%)
  (define this (new GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory% [jclass "GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory"]))
  (GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 this)
  this)



