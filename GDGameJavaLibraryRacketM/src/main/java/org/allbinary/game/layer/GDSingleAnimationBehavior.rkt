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
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDAnimationBehaviorBase.rkt"))

(define GDSingleAnimationBehavior%
  (class GDAnimationBehaviorBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDSingleAnimationBehavior")
    (field [f_elapsedTime 0])
    (define/override (jm_animate_3 _gdObject _initIndexedAnimationInterfaceArray _timeDelta)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "animate" _e)))])
            (JR.update! (JR.get-field f_elapsedTime this) jold (JR.i64 (+ jold _timeDelta)))
            (when (> (JR.get-field f_elapsedTime this) 200)
                (begin
                (JR.set-field! f_elapsedTime this (JR.i64 (- (JR.get-field f_elapsedTime this) 200)))
                (JR.send (vector-ref _initIndexedAnimationInterfaceArray (JR.get-field f_animation _gdObject)) jm_nextFrame_0)))))))))
(define (GDSingleAnimationBehavior.jclassValue) GDSingleAnimationBehavior%)
(JR.registerType "GDSingleAnimationBehavior" GDSingleAnimationBehavior%)

(JR.registerClass! GDSingleAnimationBehavior% GDAnimationBehaviorBase% #f)

(define GDSingleAnimationBehavior.jcell_instance 'jnone)
(define (GDSingleAnimationBehavior.jstatic_instance)
  (JR.clinitChain GDAnimationBehaviorBase%)
  (when (eq? GDSingleAnimationBehavior.jcell_instance 'jnone) (set! GDSingleAnimationBehavior.jcell_instance (GDSingleAnimationBehavior.jnew_0)))
  GDSingleAnimationBehavior.jcell_instance)
(define (GDSingleAnimationBehavior.jsetstatic_instance value)
  (JR.clinitChain GDAnimationBehaviorBase%) (set! GDSingleAnimationBehavior.jcell_instance value))

(define (GDSingleAnimationBehavior.jinit_0 this)
  (GDAnimationBehaviorBase.jinit_0 this)
    (set-field! f_elapsedTime this 0)
  (void))
(define (GDSingleAnimationBehavior.jnew_0)
  (JR.clinitChain GDAnimationBehaviorBase%)
  (define this (new GDSingleAnimationBehavior% [jclass "GDSingleAnimationBehavior"]))
  (GDSingleAnimationBehavior.jinit_0 this)
  this)

(define (GDSingleAnimationBehavior.jm_getInstance_0)
  (JR.clinitChain GDAnimationBehaviorBase%)
    (let ()
      (let/ec jreturn
        (jreturn (GDSingleAnimationBehavior.jstatic_instance)))))



