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
  "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory.rkt" (GraphicsFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt"))

(define GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory%
  (class BaseResourceAnimationInterfaceFactoryInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory")
    (define/override (jm_init_1 _level)
    (let ()
      (let/ec jreturn
        (JR.send this jm_initImageCache_2 (ImageCacheFactory.jm_getInstance_0) _level))))
    (define/override (jm_initImageCache_2 _imageCache _level)
    (let ([_portion JR.null][_loadingString JR.null][_index JR.null][_progressCanvas JR.null])
      (let/ec jreturn
        (when (JR.send this jm_isInitialized_0)
            (begin
            (jreturn (void))))
        (set! _portion 120)
        (set! _loadingString (JR.concat (JR.send this jm_toString_0) " Loading: "))
        (set! _index 0)
        (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (JR.send _progressCanvas jm_addNormalPortion_2 _portion (JR.concat _loadingString (JR.str (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))))
        (JR.send this jm_addRectangles_0)
        (JR.send _progressCanvas jm_addNormalPortion_2 _portion (JR.concat _loadingString (JR.str (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))))
        (super jm_init_1 _level))))
    (define/override (jm_isLoadingLevel_1 _level)
    (let ()
      (let/ec jreturn
        (if (and (> _level 0) (< _level (JR.i32 (- (Integer.jstatic_MAX_VALUE) 100))))
            (begin
            (jreturn #t))
            (begin
            (jreturn (super jm_isLoadingLevel_1 _level)))))))
    (define/override (jm_isFeature_0)
    (let ([_features JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (if (and (and (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0))) (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_TO_ARRAY_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0)))) (not (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_addRectangles_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jclassValue) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory%)
(JR.registerType "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory%)

(JR.registerClass! GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory% BaseResourceAnimationInterfaceFactoryInterfaceFactory% #f)

(define GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_IMAGE_ANIMATIONS 'jnone)
(define (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jstatic_DEFAULT_IMAGE_ANIMATIONS)
  (when (eq? GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_IMAGE_ANIMATIONS 'jnone) (set! GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_IMAGE_ANIMATIONS "Image Animations"))
  GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_IMAGE_ANIMATIONS)
(define (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jsetstatic_DEFAULT_IMAGE_ANIMATIONS value)
  (JR.clinitChain BaseResourceAnimationInterfaceFactoryInterfaceFactory%) (set! GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_IMAGE_ANIMATIONS value))

(define (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_1 this _name)
  (BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_4 this _name (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0) (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0) (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_1 _name)
  (JR.clinitChain BaseResourceAnimationInterfaceFactoryInterfaceFactory%)
  (define this (new GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory% [jclass "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory"]))
  (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_1 this _name)
  this)



