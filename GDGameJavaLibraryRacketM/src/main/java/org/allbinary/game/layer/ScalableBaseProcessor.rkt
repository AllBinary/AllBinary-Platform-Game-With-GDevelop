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
(provide (all-defined-out))

(define ScalableBaseProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.ScalableBaseProcessor")
    (define/public (jm_process_2 _gameLayer _initIndexedAnimationInterface)
    (let ()
      (let/ec jreturn (void))))))
(define (ScalableBaseProcessor.jclassValue) ScalableBaseProcessor%)
(JR.registerType "ScalableBaseProcessor" ScalableBaseProcessor%)

(define ScalableBaseProcessor.jcell_instance 'jnone)
(define (ScalableBaseProcessor.jstatic_instance)
  (when (eq? ScalableBaseProcessor.jcell_instance 'jnone) (set! ScalableBaseProcessor.jcell_instance (ScalableBaseProcessor.jnew_0)))
  ScalableBaseProcessor.jcell_instance)
(define (ScalableBaseProcessor.jsetstatic_instance value) (set! ScalableBaseProcessor.jcell_instance value))

(define (ScalableBaseProcessor.jinit_0 this)
  (void))
(define (ScalableBaseProcessor.jnew_0)
  (define this (new ScalableBaseProcessor% [jclass "ScalableBaseProcessor"]))
  (ScalableBaseProcessor.jinit_0 this)
  this)

(define (ScalableBaseProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ScalableBaseProcessor.jstatic_instance)))))



