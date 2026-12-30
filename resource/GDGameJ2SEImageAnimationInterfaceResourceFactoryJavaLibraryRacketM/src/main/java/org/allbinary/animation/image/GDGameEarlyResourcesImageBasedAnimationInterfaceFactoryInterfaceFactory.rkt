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
  "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt")
(lazy-require ["../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory.rkt" (ResourceLoadingLevelFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory.rkt" (GraphicsFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt"))

(define GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%
  (class BaseResourceAnimationInterfaceFactoryInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory")
    (define/override (jm_init_1 _level)
    (let ()
      (let/ec jreturn
        (JR.send this jm_initImageCache_2 (ImageCacheFactory.jm_getInstance_0) _level))))
    (define/override (jm_initImageCache_2 _imageCache _level)
    (let ()
      (let/ec jreturn
        (when (JR.send this jm_isInitialized_0)
            (begin
            (jreturn (void))))
        (super jm_init_1 _level))))
    (define/override (jm_isFeature_0)
    (let ([_features JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (if (and (and (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0))) (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_TO_ARRAY_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0)))) (not (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/override (jm_isLoadingLevel_1 _level)
    (let ()
      (let/ec jreturn
        (if (= _level (JR.send (JR.get-field f_LOAD_EARLY (ResourceLoadingLevelFactory.jm_getInstance_0)) jm_getLevel_0))
            (begin
            (jreturn #t))
            (begin
            (jreturn (super jm_isLoadingLevel_1 _level)))))))
    (define/public (jm_addRectangles_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclassValue) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%)
(JR.registerType "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%)

(JR.registerClass! GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory% BaseResourceAnimationInterfaceFactoryInterfaceFactory% #f)

(define GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_EARLY_IMAGE_ANIMATIONS 'jnone)
(define (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS)
  (when (eq? GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_EARLY_IMAGE_ANIMATIONS 'jnone) (set! GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_EARLY_IMAGE_ANIMATIONS "Early Image Animations"))
  GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_EARLY_IMAGE_ANIMATIONS)
(define (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jsetstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS value)
  (JR.clinitChain BaseResourceAnimationInterfaceFactoryInterfaceFactory%) (set! GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_EARLY_IMAGE_ANIMATIONS value))

(define (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_1 this _name)
  (BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_4 this _name (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0) (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0) (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_1 _name)
  (JR.clinitChain BaseResourceAnimationInterfaceFactoryInterfaceFactory%)
  (define this (new GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory% [jclass "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"]))
  (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_1 this _name)
  this)



