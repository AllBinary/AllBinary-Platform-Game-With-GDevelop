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
;; package org.allbinary.game.layout

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BaseOffsetBehavior%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.BaseOffsetBehavior")
    (define/public (jm_PointX_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_PointY_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn 0))))))
(define (BaseOffsetBehavior.jclassValue) BaseOffsetBehavior%)
(JR.registerType "BaseOffsetBehavior" BaseOffsetBehavior%)

(define BaseOffsetBehavior.jcell_instance 'jnone)
(define (BaseOffsetBehavior.jstatic_instance)
  (when (eq? BaseOffsetBehavior.jcell_instance 'jnone) (set! BaseOffsetBehavior.jcell_instance (BaseOffsetBehavior.jnew_0)))
  BaseOffsetBehavior.jcell_instance)
(define (BaseOffsetBehavior.jsetstatic_instance value) (set! BaseOffsetBehavior.jcell_instance value))

(define (BaseOffsetBehavior.jinit_0 this)
  (void))
(define (BaseOffsetBehavior.jnew_0)
  (define this (new BaseOffsetBehavior% [jclass "BaseOffsetBehavior"]))
  (BaseOffsetBehavior.jinit_0 this)
  this)

(define (BaseOffsetBehavior.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BaseOffsetBehavior.jstatic_instance)))))



