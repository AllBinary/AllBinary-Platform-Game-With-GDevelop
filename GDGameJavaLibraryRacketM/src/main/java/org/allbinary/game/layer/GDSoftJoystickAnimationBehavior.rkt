#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
  "./GDAnimationBehaviorBase.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDAnimationBehaviorBase.rkt"))

(define GDSoftJoystickAnimationBehavior%
  (class GDAnimationBehaviorBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDSoftJoystickAnimationBehavior")
    (field [f_touchMotionGestureFactory JR.null])
    (field [f_initialX 0])
    (field [f_initialY 0])
    (define/override (jm_init_2 _gdObject _animationInterfaceFactoryInterfaceArray)
    (let ([_indexedAnimationArray JR.null][_simultaneousCompoundIndexedAnimation JR.null][_animation JR.null])
      (let/ec jreturn
        (set! _indexedAnimationArray (super jm_init_2 _gdObject _animationInterfaceFactoryInterfaceArray))
        (set! _simultaneousCompoundIndexedAnimation (vector-ref _indexedAnimationArray 0))
        (set! _animation (vector-ref (JR.send _simultaneousCompoundIndexedAnimation jm_getAnimationInterfaceArray_0) 1))
        (when (JR.send (GDConfig.jm_getInstance_0) jm_isFingerControls_0)
            (begin
            (JR.send _animation jm_setDx_1 (arithmetic-shift (JR.get-field f_width _gdObject) (- (bitwise-and 2 31))))
            (JR.send _animation jm_setDy_1 (arithmetic-shift (JR.get-field f_height _gdObject) (- (bitwise-and 2 31))))))
        (JR.set-field! f_initialX this (JR.send _animation jm_getDx_0))
        (JR.set-field! f_initialY this (JR.send _animation jm_getDy_0))
        (jreturn _indexedAnimationArray))))
    (define/override (jm_set_2 _gameLayer _gdObject)
    (let ([_simultaneousCompoundIndexedAnimation JR.null][_animation JR.null][_softJoystickInterface JR.null][_point JR.null])
      (let/ec jreturn
        (set! _simultaneousCompoundIndexedAnimation (vector-ref (JR.send _gameLayer jm_getIndexedAnimationInterfaceArray_0) 0))
        (set! _animation (vector-ref (JR.send _simultaneousCompoundIndexedAnimation jm_getAnimationInterfaceArray_0) 1))
        (set! _softJoystickInterface _gdObject)
        (set! _point (JR.send _softJoystickInterface jm_getPoint_0))
        (if (eq? _point (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)))
            (begin
            (JR.send _animation jm_setDx_1 (JR.get-field f_initialX this))
            (JR.send _animation jm_setDy_1 (JR.get-field f_initialY this)))
            (begin
            (JR.send _animation jm_setDx_1 (JR.i32 (- (JR.i32 (- (JR.send _point jm_getX_0) (JR.send _gameLayer jm_getXP_0))) (arithmetic-shift (JR.send _gameLayer jm_getWidth_0) (- (bitwise-and 2 31))))))
            (JR.send _animation jm_setDy_1 (JR.i32 (- (JR.i32 (- (JR.send _point jm_getY_0) (JR.send _gameLayer jm_getYP_0))) (arithmetic-shift (JR.send _gameLayer jm_getHeight_0) (- (bitwise-and 2 31)))))))))))))
(define (GDSoftJoystickAnimationBehavior.jclassValue) GDSoftJoystickAnimationBehavior%)
(JR.registerType "GDSoftJoystickAnimationBehavior" GDSoftJoystickAnimationBehavior%)

(JR.registerClass! GDSoftJoystickAnimationBehavior% GDAnimationBehaviorBase% #f)

(define (GDSoftJoystickAnimationBehavior.jinit_0 this)
  (GDAnimationBehaviorBase.jinit_0 this)
    (set-field! f_touchMotionGestureFactory this (TouchMotionGestureFactory.jm_getInstance_0))
    
    
  (void))
(define (GDSoftJoystickAnimationBehavior.jnew_0)
  (JR.clinitChain GDAnimationBehaviorBase%)
  (define this (new GDSoftJoystickAnimationBehavior% [jclass "GDSoftJoystickAnimationBehavior"]))
  (GDSoftJoystickAnimationBehavior.jinit_0 this)
  this)



