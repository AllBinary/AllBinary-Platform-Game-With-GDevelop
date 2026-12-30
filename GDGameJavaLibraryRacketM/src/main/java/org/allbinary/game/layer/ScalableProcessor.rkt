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
  "./ScalableBaseProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ScalableBaseProcessor.rkt"))

(define ScalableProcessor%
  (class ScalableBaseProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.ScalableProcessor")
    (define/override (jm_process_2 _gameLayer _initIndexedAnimationInterface)
    (let ([_gdObject JR.null])
      (let/ec jreturn
        (set! _gdObject (JR.get-field f_gdObject _gameLayer))
        (JR.send _initIndexedAnimationInterface jm_setScale_2 (JR.get-field f_scaleX _gdObject) (JR.get-field f_scaleY _gdObject)))))))
(define (ScalableProcessor.jclassValue) ScalableProcessor%)
(JR.registerType "ScalableProcessor" ScalableProcessor%)

(JR.registerClass! ScalableProcessor% ScalableBaseProcessor% #f)

(define ScalableProcessor.jcell_instance 'jnone)
(define (ScalableProcessor.jstatic_instance)
  (JR.clinitChain ScalableBaseProcessor%)
  (when (eq? ScalableProcessor.jcell_instance 'jnone) (set! ScalableProcessor.jcell_instance (ScalableProcessor.jnew_0)))
  ScalableProcessor.jcell_instance)
(define (ScalableProcessor.jsetstatic_instance value)
  (JR.clinitChain ScalableBaseProcessor%) (set! ScalableProcessor.jcell_instance value))

(define (ScalableProcessor.jinit_0 this)
  (ScalableBaseProcessor.jinit_0 this)
  (void))
(define (ScalableProcessor.jnew_0)
  (JR.clinitChain ScalableBaseProcessor%)
  (define this (new ScalableProcessor% [jclass "ScalableProcessor"]))
  (ScalableProcessor.jinit_0 this)
  this)

(define (ScalableProcessor.jm_getInstance_0)
  (JR.clinitChain ScalableBaseProcessor%)
    (let ()
      (let/ec jreturn
        (jreturn (ScalableProcessor.jstatic_instance)))))



