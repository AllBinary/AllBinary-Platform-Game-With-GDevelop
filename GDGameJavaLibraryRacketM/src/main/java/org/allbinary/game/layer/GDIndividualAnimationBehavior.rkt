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
  "../../../../java/lang/Long.rkt"
  "./GDAnimationBehaviorBase.rkt")
(lazy-require ["../../../../org/allbinary/animation/IndexedAnimationBehavior.rkt" (IndexedAnimationBehavior.jclassValue)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDAnimationBehaviorBase.rkt"))

(define GDIndividualAnimationBehavior%
  (class GDAnimationBehaviorBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDIndividualAnimationBehavior")
    (define/override (jm_animate_3 _gdObject _initIndexedAnimationInterfaceArray _timeDelta)
    (let ([_indexedAnimation JR.null][_expected JR.null][_timing JR.null][_forward JR.null][_looping JR.null][_delay JR.null][_scaledDelta JR.null][_elapsed JR.null][_steps JR.null][_size JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "animate" _e)))])
            (when (or (<= _timeDelta 0) (= (JR.get-field f_timeScale _gdObject) 0.0))
                (begin
                (jreturn (void))))
            (set! _indexedAnimation (vector-ref _initIndexedAnimationInterfaceArray (JR.get-field f_animation _gdObject)))
            (set! _expected (JR.send _gdObject jm_animationFrameCount_0))
            (when (and (> _expected 0) (not (= _expected (JR.send _indexedAnimation jm_getSize_0))))
                (begin
                (jreturn (void))))
            (set! _timing (JR.send _indexedAnimation jm_getAnimationBehavior_0))
            (set! _forward (> (JR.get-field f_timeScale _gdObject) 0.0))
            (set! _looping (< (JR.get-field f_loopTotal _timing) 0))
            (set! _delay (JR.get-field f_frameDelayTime _timing))
            (set! _scaledDelta (JR.round JR.d2i (JR.i64 (* _timeDelta (abs (JR.toDouble (JR.get-field f_timeScale _gdObject)))))))
            (set! _elapsed (JR.i64 (+ (min (JR.get-field f_elapsedTime _timing) (JR.i64 (- (Long.jstatic_MAX_VALUE) _scaledDelta))) _scaledDelta)))
            (set! _steps (if (> _delay 0) (JR.ldiv _elapsed _delay) 1))
            (JR.set-field! f_elapsedTime _timing (if (> _delay 0) (JR.irem _elapsed _delay) 0))
            (set! _size (JR.send _indexedAnimation jm_getSize_0))
            (if (and _looping (> _size 0))
                (begin
                (set! _steps (JR.irem _steps _size)))
                (begin
                (set! _steps (min _steps (max 1 _size)))))
            (let/ec jbreak (let jloop () (when (> _steps 0)
                    (let/ec jcontinue
                (when (and (and (not _looping) _forward) (JR.send _indexedAnimation jm_isLastFrame_0))
                    (begin
                    (JR.set-field! f_elapsedTime _timing _delay)
                    (jbreak (void))))
                (if _forward
                    (begin
                    (JR.send _indexedAnimation jm_nextFrame_0))
                    (begin
                    (JR.send _indexedAnimation jm_previousFrame_0)))
                (set! _steps (JR.i64 (- _steps 1)))) (jloop))))))))))
(define (GDIndividualAnimationBehavior.jclassValue) GDIndividualAnimationBehavior%)
(JR.registerType "GDIndividualAnimationBehavior" GDIndividualAnimationBehavior%)

(JR.registerClass! GDIndividualAnimationBehavior% GDAnimationBehaviorBase% #f)

(define GDIndividualAnimationBehavior.jcell_instance 'jnone)
(define (GDIndividualAnimationBehavior.jstatic_instance)
  (JR.clinitChain GDAnimationBehaviorBase%)
  (when (eq? GDIndividualAnimationBehavior.jcell_instance 'jnone) (set! GDIndividualAnimationBehavior.jcell_instance (GDIndividualAnimationBehavior.jnew_0)))
  GDIndividualAnimationBehavior.jcell_instance)
(define (GDIndividualAnimationBehavior.jsetstatic_instance value)
  (JR.clinitChain GDAnimationBehaviorBase%) (set! GDIndividualAnimationBehavior.jcell_instance value))

(define (GDIndividualAnimationBehavior.jinit_0 this)
  (GDAnimationBehaviorBase.jinit_0 this)
  (void))
(define (GDIndividualAnimationBehavior.jnew_0)
  (JR.clinitChain GDAnimationBehaviorBase%)
  (define this (new GDIndividualAnimationBehavior% [jclass "GDIndividualAnimationBehavior"]))
  (GDIndividualAnimationBehavior.jinit_0 this)
  this)

(define (GDIndividualAnimationBehavior.jm_getInstance_0)
  (JR.clinitChain GDAnimationBehaviorBase%)
    (let ()
      (let/ec jreturn
        (jreturn (GDIndividualAnimationBehavior.jstatic_instance)))))

(define (GDIndividualAnimationBehavior.jm_hasAnimationEnded_1 _current)
  (JR.clinitChain GDAnimationBehaviorBase%)
    (let ([_behavior JR.null])
      (let/ec jreturn
        (when (or (not (JR.send _current jm_isLastFrame_0)) (not (is-a? (JR.send _current jm_getAnimationBehavior_0) (IndexedAnimationBehavior.jclassValue))))
            (begin
            (jreturn #f)))
        (set! _behavior (JR.send _current jm_getAnimationBehavior_0))
        (jreturn (and (>= (JR.get-field f_loopTotal _behavior) 0) (>= (JR.get-field f_elapsedTime _behavior) (JR.get-field f_frameDelayTime _behavior)))))))



