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
  "./GDTwodBehavior.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GDTwodBehavior.rkt"))

(define GDThreedBehavior%
  (class GDTwodBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDThreedBehavior")
    (field [f_rotationAnimationInterfaceArray JR.null])
    (field [f_rotationRemainderZ 0.0])
    (define/override (jm_reset_2 _gameLayer _gdObject)
    (let ()
      (let/ec jreturn
        (super jm_reset_2 _gameLayer _gdObject)
        (JR.set-field! f_rotationRemainderZ this 0.0))))
    (define/override (jm_updateRotation_2 _gameLayer _timeDelta)
    (let ([_gdObject JR.null][_newPortion JR.null][_angleAdjustment JR.null])
      (let/ec jreturn
        (super jm_updateRotation_2 _gameLayer _timeDelta)
        (set! _gdObject (JR.get-field f_gdObject _gameLayer))
        (set! _newPortion (JR.f32 (JR.fdiv (JR.f32 (* (JR.get-field f_rotationZP _gdObject) (JR.f32 _timeDelta))) (JR.f32 1000.0))))
        (JR.set-field! f_rotationRemainderZ this (JR.f32 (+ (JR.get-field f_rotationRemainderZ this) _newPortion)))
        (set! _angleAdjustment (JR.castIntegral 'SHORT (JR.get-field f_rotationRemainderZ this)))
        (if (not (= _angleAdjustment 0))
            (begin
            (JR.set-field! f_angleP _gdObject (JR.castIntegral 'SHORT (JR.i32 (+ (JR.get-field f_angleP _gdObject) _angleAdjustment))))
            (JR.send this jm_setRotationZ_2 _gdObject _angleAdjustment)
            (JR.update! (JR.get-field f_rotationRemainderZ this) jold (JR.f32 (- jold (JR.f32 _angleAdjustment)))))
            (begin
            (void))))))
    (define/public (jm_setRotationZ_2 _gdObject _angleAdjustment)
    (let ([_rotationAnimation JR.null][_value JR.null])
      (let/ec jreturn
        (set! _rotationAnimation (vector-ref (JR.get-field f_rotationAnimationInterfaceArray this) (JR.get-field f_animation _gdObject)))
        (if (> _angleAdjustment 0)
            (begin
            (set! _value _angleAdjustment)
            (let/ec jbreak (let jloop () (when (> _value 0)
                    (let/ec jcontinue
                (JR.send _rotationAnimation jm_nextRotationZ_0)
                (set! _value (JR.i16 (- _value 1)))) (jloop)))))
            (begin
            (set! _value _angleAdjustment)
            (let/ec jbreak (let jloop () (when (< _value 0)
                    (let/ec jcontinue
                (JR.send _rotationAnimation jm_previousRotationZ_0)
                (set! _value (JR.i16 (+ _value 1)))) (jloop)))))))))))
(define (GDThreedBehavior.jclassValue) GDThreedBehavior%)
(JR.registerType "GDThreedBehavior" GDThreedBehavior%)

(JR.registerClass! GDThreedBehavior% GDTwodBehavior% #f)

(define (GDThreedBehavior.jinit_2 this _animationBehavior _rotationAnimationInterfaceArray)
  (GDTwodBehavior.jinit_1 this _animationBehavior)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_rotationAnimationInterfaceArray this _rotationAnimationInterfaceArray))))
(define (GDThreedBehavior.jnew_2 _animationBehavior _rotationAnimationInterfaceArray)
  (JR.clinitChain GDTwodBehavior%)
  (define this (new GDThreedBehavior% [jclass "GDThreedBehavior"]))
  (GDThreedBehavior.jinit_2 this _animationBehavior _rotationAnimationInterfaceArray)
  this)



