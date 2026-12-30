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
  "./CompoundAnimationInterfaceFactory.rkt")
(lazy-require ["../../../../org/allbinary/media/ScaleProperties.rkt" (ScaleProperties.jstatic_instance)])
(lazy-require ["./ScrollBarAnimation.rkt" (ScrollBarAnimation.jnew_4)])
(provide (all-defined-out))
(provide (all-from-out "./CompoundAnimationInterfaceFactory.rkt"))

(define ScrollBarAnimationInterfaceFactory%
  (class CompoundAnimationInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.compound.ScrollBarAnimationInterfaceFactory")
    (field [f_width 0])
    (field [f_height 0])
    (field [f_scaleProperties JR.null])
    (define/override (jm_createArray_1 _size)
    (let ()
      (let/ec jreturn
        (jreturn (JR.newArray JR.null _size)))))
    (define/override (jm_createAnimation_1 _animationInterfaceArray)
    (let ()
      (let/ec jreturn
        (jreturn (ScrollBarAnimation.jnew_4 _animationInterfaceArray (JR.get-field f_scaleWidth (JR.get-field f_scaleProperties this)) (JR.get-field f_scaleHeight (JR.get-field f_scaleProperties this)) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))
    (define/override (jm_setInitialScale_1 _scaleProperties)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scaleProperties this _scaleProperties))))))
(define (ScrollBarAnimationInterfaceFactory.jclassValue) ScrollBarAnimationInterfaceFactory%)
(JR.registerType "ScrollBarAnimationInterfaceFactory" ScrollBarAnimationInterfaceFactory%)

(JR.registerClass! ScrollBarAnimationInterfaceFactory% CompoundAnimationInterfaceFactory% #f)

(define (ScrollBarAnimationInterfaceFactory.jinit_4 this _basicAnimationInterfaceFactoryInterfaceArray _width _height _animationBehaviorFactory)
  (CompoundAnimationInterfaceFactory.jinit_2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
    
    
    (set-field! f_scaleProperties this (ScaleProperties.jstatic_instance))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height))))
(define (ScrollBarAnimationInterfaceFactory.jnew_4 _basicAnimationInterfaceFactoryInterfaceArray _width _height _animationBehaviorFactory)
  (JR.clinitChain CompoundAnimationInterfaceFactory%)
  (define this (new ScrollBarAnimationInterfaceFactory% [jclass "ScrollBarAnimationInterfaceFactory"]))
  (ScrollBarAnimationInterfaceFactory.jinit_4 this _basicAnimationInterfaceFactoryInterfaceArray _width _height _animationBehaviorFactory)
  this)



