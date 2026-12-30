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
(lazy-require ["./GDRectOnlyPrimitiveDrawing.rkt" (GDRectOnlyPrimitiveDrawing.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.rkt"))

(define GDRectOnlyPrimitiveDrawingAnimationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory")
    (define/public (jm_getInstance_1 _instanceId)
    (let ()
      (let/ec jreturn
        (jreturn (GDRectOnlyPrimitiveDrawing.jnew_0)))))
    (define/public (jm_getInstanceAnimation_1 _animationInterface)
    (let ()
      (let/ec jreturn
        (jreturn (GDRectOnlyPrimitiveDrawing.jnew_0)))))
    (define/public (jm_setInitialScale_1 _scaleProperties)
    (let ()
      (let/ec jreturn (void))))))
(define (GDRectOnlyPrimitiveDrawingAnimationFactory.jclassValue) GDRectOnlyPrimitiveDrawingAnimationFactory%)
(JR.registerType "GDRectOnlyPrimitiveDrawingAnimationFactory" GDRectOnlyPrimitiveDrawingAnimationFactory%)

(define (GDRectOnlyPrimitiveDrawingAnimationFactory.jinit_0 this)
  (void))
(define (GDRectOnlyPrimitiveDrawingAnimationFactory.jnew_0)
  (define this (new GDRectOnlyPrimitiveDrawingAnimationFactory% [jclass "GDRectOnlyPrimitiveDrawingAnimationFactory"]))
  (GDRectOnlyPrimitiveDrawingAnimationFactory.jinit_0 this)
  this)



