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
;; package org.allbinary.game.layer.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./GDItemAnimationBehavior.rkt"
  "./GDGameLayerItemStateListener.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GDItemAnimationBehavior.rkt"))
(provide (all-from-out "./GDGameLayerItemStateListener.rkt"))

(define GDTextInputAnimationBehavior%
  (class GDItemAnimationBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.form.GDTextInputAnimationBehavior")
    (define/override (jm_init_2 _gdObject _animationInterfaceFactoryInterfaceArray)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/override (jm_setAnimationArray_1 _animationArray)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_add_1 _gameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_itemStateChanged_1 _gameLayerAsItem)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_onMotionGestureEvent_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_keyPressed_1 _keyCode)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_setFocus_1 _hasFocus)
    (let ()
      (let/ec jreturn (void))))))
(define (GDTextInputAnimationBehavior.jclassValue) GDTextInputAnimationBehavior%)
(JR.registerType "GDTextInputAnimationBehavior" GDTextInputAnimationBehavior%)

(JR.registerClass! GDTextInputAnimationBehavior% GDItemAnimationBehavior% #f)

(define (GDTextInputAnimationBehavior.jinit_0 this)
  (GDItemAnimationBehavior.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GDTextInputAnimationBehavior.jnew_0)
  (JR.clinitChain GDItemAnimationBehavior%)
  (define this (new GDTextInputAnimationBehavior% [jclass "GDTextInputAnimationBehavior"]))
  (GDTextInputAnimationBehavior.jinit_0 this)
  this)



