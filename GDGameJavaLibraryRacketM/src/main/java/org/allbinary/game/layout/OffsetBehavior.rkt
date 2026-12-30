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
  "../../../../allbinary_java.rkt"
  "./BaseOffsetBehavior.rkt")
(provide (all-defined-out))
(provide (all-from-out "./BaseOffsetBehavior.rkt"))

(define OffsetBehavior%
  (class BaseOffsetBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.OffsetBehavior")
    (define/override (jm_PointX_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn _value))))
    (define/override (jm_PointY_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn _value))))))
(define (OffsetBehavior.jclassValue) OffsetBehavior%)
(JR.registerType "OffsetBehavior" OffsetBehavior%)

(JR.registerClass! OffsetBehavior% BaseOffsetBehavior% #f)

(define OffsetBehavior.jcell_instance 'jnone)
(define (OffsetBehavior.jstatic_instance)
  (JR.clinitChain BaseOffsetBehavior%)
  (when (eq? OffsetBehavior.jcell_instance 'jnone) (set! OffsetBehavior.jcell_instance (OffsetBehavior.jnew_0)))
  OffsetBehavior.jcell_instance)
(define (OffsetBehavior.jsetstatic_instance value)
  (JR.clinitChain BaseOffsetBehavior%) (set! OffsetBehavior.jcell_instance value))

(define (OffsetBehavior.jinit_0 this)
  (BaseOffsetBehavior.jinit_0 this)
  (void))
(define (OffsetBehavior.jnew_0)
  (JR.clinitChain BaseOffsetBehavior%)
  (define this (new OffsetBehavior% [jclass "OffsetBehavior"]))
  (OffsetBehavior.jinit_0 this)
  this)

(define (OffsetBehavior.jm_getInstance_0)
  (JR.clinitChain BaseOffsetBehavior%)
    (let ()
      (let/ec jreturn
        (jreturn (OffsetBehavior.jstatic_instance)))))



