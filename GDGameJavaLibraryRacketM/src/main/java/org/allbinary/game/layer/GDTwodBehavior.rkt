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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDTwodBehavior%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDTwodBehavior")
    (field [f_animationBehavior JR.null])
    (field [f_rotationRemainder 0.0])
    (define/public (jm_process_2 _gdObject _rotationAnimation)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_reset_2 _gameLayer _gdObject)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rotationRemainder this 0.0)
        (JR.send (JR.get-field f_animationBehavior this) jm_set_2 _gameLayer _gdObject))))
    (define/public (jm_updateRotation_2 _gameLayer _timeDelta)
    (let ([_gdObject JR.null][_newPortion JR.null][_angleAdjustment JR.null][_adjustedAngle2 JR.null])
      (let/ec jreturn
        (set! _gdObject (JR.get-field f_gdObject _gameLayer))
        (set! _newPortion (JR.f32 (JR.fdiv (JR.f32 (* (JR.get-field f_rotationP _gdObject) (JR.f32 _timeDelta))) (JR.f32 1000.0))))
        (JR.set-field! f_rotationRemainder this (JR.f32 (+ (JR.get-field f_rotationRemainder this) _newPortion)))
        (set! _angleAdjustment (JR.castIntegral 'SHORT (JR.get-field f_rotationRemainder this)))
        (if (not (= _angleAdjustment 0))
            (begin
            (set! _adjustedAngle2 (JR.i32 (+ (JR.get-field f_angleP _gdObject) _angleAdjustment)))
            (let/ec jbreak (let jloop () (when (> _adjustedAngle2 359)
                    (let/ec jcontinue
                (set! _adjustedAngle2 (JR.i32 (- _adjustedAngle2 360)))) (jloop))))
            (let/ec jbreak (let jloop () (when (< _adjustedAngle2 0)
                    (let/ec jcontinue
                (set! _adjustedAngle2 (JR.i32 (+ _adjustedAngle2 360)))) (jloop))))
            (JR.send _gdObject jm_setAngle_1 (JR.castIntegral 'SHORT _adjustedAngle2))
            (JR.set-field! f_angleP _gdObject (JR.castIntegral 'SHORT _adjustedAngle2))
            (JR.send (JR.send this jm_getAnimationBehavior_0) jm_setRotation_2 _gameLayer _angleAdjustment)
            (JR.update! (JR.get-field f_rotationRemainder this) jold (JR.f32 (- jold (JR.f32 _angleAdjustment)))))
            (begin
            (void))))))
    (define/public (jm_getAnimationBehavior_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_animationBehavior this)))))))
(define (GDTwodBehavior.jclassValue) GDTwodBehavior%)
(JR.registerType "GDTwodBehavior" GDTwodBehavior%)

(define (GDTwodBehavior.jinit_1 this _animationBehavior)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_animationBehavior this _animationBehavior))))
(define (GDTwodBehavior.jnew_1 _animationBehavior)
  (define this (new GDTwodBehavior% [jclass "GDTwodBehavior"]))
  (GDTwodBehavior.jinit_1 this _animationBehavior)
  this)



