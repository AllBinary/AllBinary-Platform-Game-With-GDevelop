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
  "./GDTwodBehavior.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GDTwodBehavior.rkt"))

(define GDTwodBehavior2%
  (class GDTwodBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDTwodBehavior2")
    (field [f_rotationRemainder_pGDTwodBehavior2 0.0])))
(define (GDTwodBehavior2.jclassValue) GDTwodBehavior2%)
(JR.registerType "GDTwodBehavior2" GDTwodBehavior2%)

(JR.registerClass! GDTwodBehavior2% GDTwodBehavior% #f)

(define (GDTwodBehavior2.jinit_1 this _animationBehavior)
  (GDTwodBehavior.jinit_1 this _animationBehavior)
    
    (let ()
      (let/ec jreturn
        (void))))
(define (GDTwodBehavior2.jnew_1 _animationBehavior)
  (JR.clinitChain GDTwodBehavior%)
  (define this (new GDTwodBehavior2% [jclass "GDTwodBehavior2"]))
  (GDTwodBehavior2.jinit_1 this _animationBehavior)
  this)



