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
;; package org.allbinary.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["./TouchScreenFactory.rkt" (TouchScreenFactory.jm_getInstance_0)])
(lazy-require ["./GDGameMultiTouchButtonsBuilder.rkt" (GDGameMultiTouchButtonsBuilder.jnew_0)])
(lazy-require ["./GDGameWithSensorTouchButtonsBuilder.rkt" (GDGameWithSensorTouchButtonsBuilder.jnew_0)])
(provide (all-defined-out))

;
(define GDGameTouchButtonsBuilder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder")))
(define (GDGameTouchButtonsBuilder.jclassValue) GDGameTouchButtonsBuilder%)
(JR.registerType "GDGameTouchButtonsBuilder" GDGameTouchButtonsBuilder%)

(define (GDGameTouchButtonsBuilder.jinit_0 this)
  (void))
(define (GDGameTouchButtonsBuilder.jnew_0)
  (define this (new GDGameTouchButtonsBuilder% [jclass "GDGameTouchButtonsBuilder"]))
  (GDGameTouchButtonsBuilder.jinit_0 this)
  this)

(define (GDGameTouchButtonsBuilder.jm_getInstance_1 _sensorGameUpdateProcessor)
    (let ()
      (let/ec jreturn
        (if (JR.send _sensorGameUpdateProcessor jm_isAnySensor_0)
            (begin
            (jreturn (GDGameWithSensorTouchButtonsBuilder.jnew_0)))
            (if (JR.send (TouchScreenFactory.jm_getInstance_0) jm_isMultiTouch_0)
            (begin
            (jreturn (GDGameMultiTouchButtonsBuilder.jnew_0)))
            (begin
            (jreturn (GDGameMultiTouchButtonsBuilder.jnew_0))))))))



