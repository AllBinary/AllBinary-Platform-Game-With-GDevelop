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
;; package org.allbinary.animation.compound

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/IndexedAnimation.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../../org/allbinary/game/layer/SWTUtil.rkt" (SWTUtil.jstatic_isSWT)])
(lazy-require ["../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/IndexedAnimation.rkt"))

;Similar to ScollBar
(define SliderAnimation%
  (class IndexedAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.compound.SliderAnimation")
    (field [f_animationInterfaceArray JR.null])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_dx 0])
    (field [f_value 0])
    (field [f_hasFocus #f])
    (define/public (jm_dxhack_0)
    (let ()
      (let/ec jreturn
        (if (J2MEUtil.jm_isHTML_0)
            (begin
            (jreturn (JR.idiv (JR.i32 (* (JR.get-field f_height this) 2)) 3)))
            (begin
            (jreturn (JR.get-field f_height this)))))))
    (define/override (jm_setFrame_1 _frameIndex)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.length (JR.get-field f_animationInterfaceArray this)))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) _index) jm_setFrame_1 _frameIndex)) (jloop))))))))
    (define/override (jm_getFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) 0) jm_getFrame_0)))))
    (define/override (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) 0) jm_getSize_0)))))
    (define/override (jm_previousFrame_0)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.length (JR.get-field f_animationInterfaceArray this)))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) _index) jm_previousFrame_0)) (jloop))))))))
    (define/override (jm_setSequence_1 _sequence)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getSequence_0)
    (let ()
      (let/ec jreturn
        (jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))
    (define/override (jm_nextFrame_0)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.length (JR.get-field f_animationInterfaceArray this)))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) _index) jm_nextFrame_0)) (jloop))))))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length (JR.get-field f_animationInterfaceArray this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) _index) jm_paintXY_3 _graphics _x _y))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/override (jm_paintThreedXYZ_4 _graphics _x _y _z)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length (JR.get-field f_animationInterfaceArray this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) _index) jm_paintThreedXYZ_4 _graphics _x _y _z))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getAnimationInterfaceArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_animationInterfaceArray this)))))
    (define/public (jm_setAnimationInterfaceArray_1 _animationInterfaceArray)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_animationInterfaceArray this _animationInterfaceArray))))
    (define/public (jm_setValue_1 _value)
    (let ([_newDx JR.null][_customTextAnimation JR.null])
      (let/ec jreturn
        (when (and (>= _value 0) (< _value 101))
            (begin
            (JR.set-field! f_value this _value)
            (set! _newDx (JR.i32 (+ (JR.get-field f_dx this) (JR.idiv (JR.i32 (* _value (JR.get-field f_width this))) 100))))
            (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) 3) jm_setDx_1 _newDx)
            (set! _customTextAnimation (vector-ref (JR.get-field f_animationInterfaceArray this) 4))
            (JR.send _customTextAnimation jm_setText_1 (JR.str (JR.get-field f_value this)))
            (JR.send _customTextAnimation jm_setDx_1 (JR.i32 (- (JR.i32 (+ _newDx (JR.idiv (JR.send this jm_getThumbWidth_0) 2))) (JR.idiv (JR.send _customTextAnimation jm_getWidth_0) 2)))))))))
    (define/public (jm_setValue2_1 _thumbX)
    (let ([_usedThumbX JR.null][_maxX JR.null][_value JR.null])
      (let/ec jreturn
        (set! _usedThumbX _thumbX)
        (set! _maxX (JR.get-field f_width this))
        (if (and (>= _thumbX (JR.get-field f_dx this)) (< _thumbX (JR.i32 (+ (JR.get-field f_dx this) (JR.get-field f_width this)))))
            (begin
            (void))
            (if (< _thumbX 0)
            (begin
            (set! _usedThumbX 0))
            (when (> _thumbX _maxX)
            (begin
            (set! _usedThumbX _maxX)))))
        (set! _value (JR.idiv (JR.i32 (* 100 _usedThumbX)) (JR.get-field f_width this)))
        (when (> _value 100)
            (begin
            (set! _value 100)))
        (JR.send this jm_setValue_1 _value))))
    (define/public (jm_getThumbDx_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) 3) jm_getDx_0)))))
    (define/public (jm_getThumbWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) 3) jm_getWidth_0)))))
    (define/public (jm_getValue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_value this)))))
    (define/public (jm_setFocus_1 _hasFocus)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hasFocus this _hasFocus))))))
(define (SliderAnimation.jclassValue) SliderAnimation%)
(JR.registerType "SliderAnimation" SliderAnimation%)

(JR.registerClass! SliderAnimation% IndexedAnimation% #f)

(define (SliderAnimation.jinit_4 this _animationInterfaceArray _width _height _animationBehavior)
  (IndexedAnimation.jinit_1 this _animationBehavior)
    
    
    
    
    
    
    (let ([_animation JR.null][_h JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_animationInterfaceArray this _animationInterfaceArray)
        (JR.set-field! f_dx this (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) 3) jm_getDx_0))
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (set! _animation (vector-ref (JR.get-field f_animationInterfaceArray this) 4))
        (if (SWTUtil.jstatic_isSWT)
            (begin
            (set! _h (JR.send this jm_dxhack_0))
            (JR.send _animation jm_setDy_1 (JR.i32 (* (JR.idiv (JR.i32 (- _h)) 3) 2))))
            (begin
            (set! _h (JR.send this jm_dxhack_0))
            (JR.send _animation jm_setDy_1 (JR.i32 (+ (JR.i32 (- _h)) (JR.idiv _h 10)))))))))
(define (SliderAnimation.jnew_4 _animationInterfaceArray _width _height _animationBehavior)
  (JR.clinitChain IndexedAnimation%)
  (define this (new SliderAnimation% [jclass "SliderAnimation"]))
  (SliderAnimation.jinit_4 this _animationInterfaceArray _width _height _animationBehavior)
  this)



