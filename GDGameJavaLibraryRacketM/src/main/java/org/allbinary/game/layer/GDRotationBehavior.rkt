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
  "./GDAnimationBehaviorBase.rkt")
(lazy-require ["../../../../org/allbinary/animation/NullRotationAnimationFactory.rkt" (NullRotationAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/GraphicsStrings.rkt" (GraphicsStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/math/FrameUtil.rkt" (FrameUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDAnimationBehaviorBase.rkt"))

(define GDRotationBehavior%
  (class GDAnimationBehaviorBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDRotationBehavior")
    (field [f_frameUtil JR.null])
    (field [f_rotationAnimationInterfaceArrayP JR.null])
    (define/override (jm_init_2 _gdObject _animationInterfaceFactoryInterfaceArray)
    (let ([_size JR.null][_initIndexedAnimationInterfaceArray JR.null][_commonStrings JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _animationInterfaceFactoryInterfaceArray))
        (set! _initIndexedAnimationInterfaceArray (JR.newArray JR.null _size))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.toString (vector-ref _animationInterfaceFactoryInterfaceArray _index))) jm_append_1 " index: ") jm_appendint_1 _index) jm_toString_0) this (JR.get-field f_CONSTRUCTOR _commonStrings) _e)
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _gdObject jm_toString_0) this (JR.get-field f_CONSTRUCTOR _commonStrings) _e)))])
                (vector-set! _initIndexedAnimationInterfaceArray _index (JR.send (vector-ref _animationInterfaceFactoryInterfaceArray _index) jm_getInstance_1 0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_rotationAnimationInterfaceArrayP this _initIndexedAnimationInterfaceArray)
        (jreturn _initIndexedAnimationInterfaceArray))))
    (define/override (jm_setAnimationArray_1 _rotationAnimationInterfaceArray)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rotationAnimationInterfaceArrayP this _rotationAnimationInterfaceArray))))
    (define/public (jm_getRotationAnimationInterfaceArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rotationAnimationInterfaceArrayP this)))))
    (define/override (jm_set_2 _gameLayer _gdObject)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length (JR.get-field f_rotationAnimationInterfaceArrayP this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_rotationAnimationInterfaceArrayP this) _index) jm_setFrame_1 (JR.send (JR.get-field f_frameUtil this) jm_getFrameForAngle_2 (JR.castIntegral 'SHORT 0) 1)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/override (jm_setRotation_2 _gameLayer _angleAdjustment)
    (let ([_gdObject JR.null][_rotationAnimation JR.null][_value JR.null])
      (let/ec jreturn
        (set! _gdObject (JR.get-field f_gdObject _gameLayer))
        (set! _rotationAnimation JR.null)
        (set! _rotationAnimation (vector-ref (JR.get-field f_rotationAnimationInterfaceArrayP this) (JR.get-field f_animation _gdObject)))
        (if (> _angleAdjustment 0)
            (begin
            (set! _value _angleAdjustment)
            (let/ec jbreak (let jloop () (when (> _value 0)
                    (let/ec jcontinue
                (JR.send _rotationAnimation jm_nextRotation_0)
                (set! _value (JR.i16 (- _value 1)))) (jloop)))))
            (begin
            (set! _value _angleAdjustment)
            (let/ec jbreak (let jloop () (when (< _value 0)
                    (let/ec jcontinue
                (JR.send _rotationAnimation jm_previousRotation_0)
                (set! _value (JR.i16 (+ _value 1)))) (jloop)))))))))
    (define/override (jm_toString_2 _gdObject _stringBuffer)
    (let ([_rotationAnimation JR.null])
      (let/ec jreturn
        (set! _rotationAnimation (vector-ref (JR.get-field f_rotationAnimationInterfaceArrayP this) (JR.get-field f_animation _gdObject)))
        (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_ANGLE (GraphicsStrings.jm_getInstance_0))) jm_appendint_1 (JR.send (JR.send _rotationAnimation jm_getAngleInfoP_0) jm_getAngle_0)))))))
(define (GDRotationBehavior.jclassValue) GDRotationBehavior%)
(JR.registerType "GDRotationBehavior" GDRotationBehavior%)

(JR.registerClass! GDRotationBehavior% GDAnimationBehaviorBase% #f)

(define (GDRotationBehavior.jinit_0 this)
  (GDAnimationBehaviorBase.jinit_0 this)
    (set-field! f_frameUtil this (FrameUtil.jm_getInstance_0))
    (set-field! f_rotationAnimationInterfaceArrayP this (JR.get-field f_NULL_ROTATION_ANIMATION_ARRAY (NullRotationAnimationFactory.jm_getFactoryInstance_0)))
  (void))
(define (GDRotationBehavior.jnew_0)
  (JR.clinitChain GDAnimationBehaviorBase%)
  (define this (new GDRotationBehavior% [jclass "GDRotationBehavior"]))
  (GDRotationBehavior.jinit_0 this)
  this)



