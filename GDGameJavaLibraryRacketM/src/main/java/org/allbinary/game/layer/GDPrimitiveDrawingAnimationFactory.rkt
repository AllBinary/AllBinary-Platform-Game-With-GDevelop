#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
  "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.rkt"
  "../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.rkt")
(lazy-require ["./GDPrimitiveDrawing.rkt" (GDPrimitiveDrawing.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.rkt"))

(define GDPrimitiveDrawingAnimationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory")
    (field [f_clearBetweenFrames #f])
    (field [f_absolute #f])
    (field [f_filled #f])
    (field [f_outlineSize 0])
    (field [f_outlineColor 0])
    (field [f_fillColor 0])
    (define/public (jm_drawing_0)
    (let ([_drawing JR.null])
      (let/ec jreturn
        (set! _drawing (GDPrimitiveDrawing.jnew_0))
        (JR.set-field! f_clearBetweenFrames _drawing (JR.get-field f_clearBetweenFrames this))
        (JR.set-field! f_absolute _drawing (JR.get-field f_absolute this))
        (JR.set-field! f_filled _drawing (JR.get-field f_filled this))
        (JR.set-field! f_outlineSize _drawing (JR.get-field f_outlineSize this))
        (JR.send _drawing jm_color_2 #f (JR.get-field f_outlineColor this))
        (JR.send _drawing jm_color_2 #t (JR.get-field f_fillColor this))
        (jreturn _drawing))))
    (define/public (jm_getInstance_1 _instanceId)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_drawing_0)))))
    (define/public (jm_getInstanceAnimation_1 _animationInterface)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_drawing_0)))))
    (define/public (jm_setInitialScale_1 _scaleProperties)
    (let ()
      (let/ec jreturn (void))))))
(define (GDPrimitiveDrawingAnimationFactory.jclassValue) GDPrimitiveDrawingAnimationFactory%)
(JR.registerType "GDPrimitiveDrawingAnimationFactory" GDPrimitiveDrawingAnimationFactory%)

(define (GDPrimitiveDrawingAnimationFactory.jinit_0 this)
  (GDPrimitiveDrawingAnimationFactory.jinit_5 this #f #t 1 0 #xffffff)
    (let ()
      (let/ec jreturn
        (void))))
(define (GDPrimitiveDrawingAnimationFactory.jnew_0)
  (define this (new GDPrimitiveDrawingAnimationFactory% [jclass "GDPrimitiveDrawingAnimationFactory"]))
  (GDPrimitiveDrawingAnimationFactory.jinit_0 this)
  this)

(define (GDPrimitiveDrawingAnimationFactory.jinit_5 this _absolute _filled _outlineSize _outlineColor _fillColor)
  (GDPrimitiveDrawingAnimationFactory.jinit_6 this _absolute _filled _outlineSize _outlineColor _fillColor #t)
    (let ()
      (let/ec jreturn
        (void))))
(define (GDPrimitiveDrawingAnimationFactory.jnew_5 _absolute _filled _outlineSize _outlineColor _fillColor)
  (define this (new GDPrimitiveDrawingAnimationFactory% [jclass "GDPrimitiveDrawingAnimationFactory"]))
  (GDPrimitiveDrawingAnimationFactory.jinit_5 this _absolute _filled _outlineSize _outlineColor _fillColor)
  this)

(define (GDPrimitiveDrawingAnimationFactory.jinit_6 this _absolute _filled _outlineSize _outlineColor _fillColor _clearBetweenFrames)
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_clearBetweenFrames this _clearBetweenFrames)
        (JR.set-field! f_absolute this _absolute)
        (JR.set-field! f_filled this _filled)
        (JR.set-field! f_outlineSize this (max 0 _outlineSize))
        (JR.set-field! f_outlineColor this _outlineColor)
        (JR.set-field! f_fillColor this _fillColor))))
(define (GDPrimitiveDrawingAnimationFactory.jnew_6 _absolute _filled _outlineSize _outlineColor _fillColor _clearBetweenFrames)
  (define this (new GDPrimitiveDrawingAnimationFactory% [jclass "GDPrimitiveDrawingAnimationFactory"]))
  (GDPrimitiveDrawingAnimationFactory.jinit_6 this _absolute _filled _outlineSize _outlineColor _fillColor _clearBetweenFrames)
  this)



