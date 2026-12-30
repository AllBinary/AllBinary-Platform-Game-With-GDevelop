#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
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
;; package org.allbinary.game.layout

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/AndroidUtil.rkt" (AndroidUtil.jm_isAndroid_0)])
(lazy-require ["../../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/SWTUtil.rkt" (SWTUtil.jstatic_isSWT)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define GDConfig%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDConfig")
    (field [f_fingerControls #f])
    (field [f_exactText #f])
    (define/public (jm_getScale_0)
    (let ()
      (let/ec jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (begin
            (jreturn (JR.f32 0.75)))
            (begin
            (jreturn (JR.f32 1.0)))))))
    (define/public (jm_getScale2_0)
    (let ()
      (let/ec jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (begin
            (jreturn (JR.f32 0.75)))
            (begin
            (jreturn (JR.f32 2.0)))))))
    (define/public (jm_getInverseScale_0)
    (let ()
      (let/ec jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (begin
            (jreturn (JR.f32 1.0)))
            (begin
            (jreturn (JR.f32 0.75)))))))
    (define/public (jm_getScaleHack_0)
    (let ()
      (let/ec jreturn
        (if (or (SWTUtil.jstatic_isSWT) (AndroidUtil.jm_isAndroid_0))
            (begin
            (jreturn 2))
            (begin
            (jreturn 3))))))
    (define/public (jm_getFontScale_1 _fontSize)
    (let ()
      (let/ec jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (begin
            (jreturn _fontSize))
            (begin
            (jreturn (JR.f32 (/ _fontSize 2.0))))))))
    (define/public (jm_getGameScale_3 _androidScale _htmlScale _j2seScale)
    (let ()
      (let/ec jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (begin
            (jreturn _androidScale))
            (begin
            (if (J2MEUtil.jm_isHTML_0)
                (begin
                (jreturn _htmlScale))
                (begin
                (jreturn _j2seScale))))))))
    (define/public (jm_setFingerControls_1 _fingerControls)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fingerControls this _fingerControls))))
    (define/public (jm_isFingerControls_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_fingerControls this)))))
    (define/public (jm_setExactText_1 _exactText)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_exactText this _exactText))))
    (define/public (jm_getTextScale_1 _layoutScale)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.get-field f_exactText this) (JR.f32 1.0) (JR.send this jm_getScaleThreed_1 _layoutScale))))))
    (define/public (jm_getScaleThreed_1 _layoutScale)
    (let ([_features JR.null][_openGLFeatureFactory JR.null][_isThreed JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (set! _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (set! _isThreed #f)
        (when (or (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_2D_AND_3D _openGLFeatureFactory)) (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_3D _openGLFeatureFactory)))
            (begin
            (set! _isThreed #t)))
        (if (and (AndroidUtil.jm_isAndroid_0) _isThreed)
            (begin
            (jreturn _layoutScale))
            (begin
            (jreturn (JR.f32 1.0)))))))))
(define (GDConfig.jclassValue) GDConfig%)
(JR.registerType "GDConfig" GDConfig%)

(define GDConfig.jcell_instance 'jnone)
(define (GDConfig.jstatic_instance)
  (when (eq? GDConfig.jcell_instance 'jnone) (set! GDConfig.jcell_instance (GDConfig.jnew_0)))
  GDConfig.jcell_instance)
(define (GDConfig.jsetstatic_instance value) (set! GDConfig.jcell_instance value))

(define (GDConfig.jinit_0 this)
    
    
  (void))
(define (GDConfig.jnew_0)
  (define this (new GDConfig% [jclass "GDConfig"]))
  (GDConfig.jinit_0 this)
  this)

(define (GDConfig.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDConfig.jstatic_instance)))))



