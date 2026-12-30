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
  "../../../../org/allbinary/animation/IndexedAnimation.rkt")
(lazy-require ["../../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/IndexedAnimation.rkt"))

;Similar to Slider
(define ScrollBarAnimation%
  (class IndexedAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.compound.ScrollBarAnimation")
    (field [f_animationInterfaceArray JR.null])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_dy 0])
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
    (let ([_newDy JR.null])
      (let/ec jreturn
        (when (and (>= _value 0) (< _value 101))
            (begin
            (JR.set-field! f_value this _value)
            (set! _newDy (JR.i32 (+ (JR.get-field f_dy this) (JR.idiv (JR.i32 (* _value (JR.get-field f_height this))) 100))))
            (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) 3) jm_setDy_1 _newDy))))))
    (define/public (jm_setValue2_1 _thumbY)
    (let ([_usedThumbX JR.null][_maxY JR.null][_value JR.null])
      (let/ec jreturn
        (set! _usedThumbX _thumbY)
        (set! _maxY (JR.get-field f_height this))
        (if (and (>= _thumbY (JR.get-field f_dy this)) (< _thumbY (JR.i32 (+ (JR.get-field f_dy this) (JR.get-field f_height this)))))
            (begin
            (void))
            (if (< _thumbY 0)
            (begin
            (set! _usedThumbX 0))
            (when (> _thumbY _maxY)
            (begin
            (set! _usedThumbX _maxY)))))
        (set! _value (JR.idiv (JR.i32 (* 100 _usedThumbX)) (JR.get-field f_height this)))
        (when (> _value 100)
            (begin
            (set! _value 100)))
        (JR.send this jm_setValue_1 _value))))
    (define/public (jm_getThumbDy_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) 3) jm_getDy_0)))))
    (define/public (jm_getThumbHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) 3) jm_getHeight_0)))))
    (define/public (jm_getValue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_value this)))))
    (define/public (jm_setFocus_1 _hasFocus)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hasFocus this _hasFocus))))))
(define (ScrollBarAnimation.jclassValue) ScrollBarAnimation%)
(JR.registerType "ScrollBarAnimation" ScrollBarAnimation%)

(JR.registerClass! ScrollBarAnimation% IndexedAnimation% #f)

(define (ScrollBarAnimation.jinit_4 this _animationInterfaceArray _width _height _animationBehavior)
  (IndexedAnimation.jinit_1 this _animationBehavior)
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_animationInterfaceArray this _animationInterfaceArray)
        (JR.set-field! f_dy this (JR.send (vector-ref (JR.get-field f_animationInterfaceArray this) 3) jm_getDy_0))
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height))))
(define (ScrollBarAnimation.jnew_4 _animationInterfaceArray _width _height _animationBehavior)
  (JR.clinitChain IndexedAnimation%)
  (define this (new ScrollBarAnimation% [jclass "ScrollBarAnimation"]))
  (ScrollBarAnimation.jinit_4 this _animationInterfaceArray _width _height _animationBehavior)
  this)



