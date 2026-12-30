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
(lazy-require ["./GDPrimitiveDrawingLinesOnly.rkt" (GDPrimitiveDrawingLinesOnly.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.rkt"))

(define GDPrimitiveDrawingLinesOnlyAnimationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory")
    (define/public (jm_getInstance_1 _instanceId)
    (let ()
      (let/ec jreturn
        (jreturn (GDPrimitiveDrawingLinesOnly.jnew_0)))))
    (define/public (jm_getInstanceAnimation_1 _animationInterface)
    (let ()
      (let/ec jreturn
        (jreturn (GDPrimitiveDrawingLinesOnly.jnew_0)))))
    (define/public (jm_setInitialScale_1 _scaleProperties)
    (let ()
      (let/ec jreturn (void))))))
(define (GDPrimitiveDrawingLinesOnlyAnimationFactory.jclassValue) GDPrimitiveDrawingLinesOnlyAnimationFactory%)
(JR.registerType "GDPrimitiveDrawingLinesOnlyAnimationFactory" GDPrimitiveDrawingLinesOnlyAnimationFactory%)

(define (GDPrimitiveDrawingLinesOnlyAnimationFactory.jinit_0 this)
  (void))
(define (GDPrimitiveDrawingLinesOnlyAnimationFactory.jnew_0)
  (define this (new GDPrimitiveDrawingLinesOnlyAnimationFactory% [jclass "GDPrimitiveDrawingLinesOnlyAnimationFactory"]))
  (GDPrimitiveDrawingLinesOnlyAnimationFactory.jinit_0 this)
  this)



