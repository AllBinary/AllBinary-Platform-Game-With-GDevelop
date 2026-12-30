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
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GDAnimationBehaviorBase%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDAnimationBehaviorBase")
    (field [f_logUtil JR.null])
    (define/public (jm_init_2 _gdObject _animationInterfaceFactoryInterfaceArray)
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
                (vector-set! _initIndexedAnimationInterfaceArray _index (JR.send (vector-ref _animationInterfaceFactoryInterfaceArray _index) jm_getInstance_1 (JR.valueCall _gdObject 'jm_hashCode_0)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _initIndexedAnimationInterfaceArray))))
    (define/public (jm_setAnimationArray_1 _rotationAnimationInterfaceArray)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_hasFocus_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_setFocus_1 _focused)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_add_1 _gameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_set_2 _gameLayer _gdObject)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setRotation_2 _gameLayer _angleAdjustment)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_animate_3 _gdObject _initIndexedAnimationInterfaceArray _timeDelta)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_toString_2 _gdObject _stringBuffer)
    (let ()
      (let/ec jreturn (void))))))
(define (GDAnimationBehaviorBase.jclassValue) GDAnimationBehaviorBase%)
(JR.registerType "GDAnimationBehaviorBase" GDAnimationBehaviorBase%)

(define GDAnimationBehaviorBase.jcell_instance 'jnone)
(define (GDAnimationBehaviorBase.jstatic_instance)
  (when (eq? GDAnimationBehaviorBase.jcell_instance 'jnone) (set! GDAnimationBehaviorBase.jcell_instance (GDAnimationBehaviorBase.jnew_0)))
  GDAnimationBehaviorBase.jcell_instance)
(define (GDAnimationBehaviorBase.jsetstatic_instance value) (set! GDAnimationBehaviorBase.jcell_instance value))

(define (GDAnimationBehaviorBase.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (GDAnimationBehaviorBase.jnew_0)
  (define this (new GDAnimationBehaviorBase% [jclass "GDAnimationBehaviorBase"]))
  (GDAnimationBehaviorBase.jinit_0 this)
  this)

(define (GDAnimationBehaviorBase.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDAnimationBehaviorBase.jstatic_instance)))))



