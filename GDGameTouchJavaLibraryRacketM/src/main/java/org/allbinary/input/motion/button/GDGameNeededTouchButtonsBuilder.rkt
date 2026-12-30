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
(lazy-require ["./GDGameNeededMultiTouchButtonsBuilder.rkt" (GDGameNeededMultiTouchButtonsBuilder.jnew_0)])
(lazy-require ["./GDGameNeededWithSensorTouchButtonsBuilder.rkt" (GDGameNeededWithSensorTouchButtonsBuilder.jnew_0)])
(provide (all-defined-out))

(define GDGameNeededTouchButtonsBuilder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder")))
(define (GDGameNeededTouchButtonsBuilder.jclassValue) GDGameNeededTouchButtonsBuilder%)
(JR.registerType "GDGameNeededTouchButtonsBuilder" GDGameNeededTouchButtonsBuilder%)

(define (GDGameNeededTouchButtonsBuilder.jinit_0 this)
  (void))
(define (GDGameNeededTouchButtonsBuilder.jnew_0)
  (define this (new GDGameNeededTouchButtonsBuilder% [jclass "GDGameNeededTouchButtonsBuilder"]))
  (GDGameNeededTouchButtonsBuilder.jinit_0 this)
  this)

(define (GDGameNeededTouchButtonsBuilder.jm_getInstance_1 _sensorGameUpdateProcessor)
    (let ()
      (let/ec jreturn
        (if (JR.send _sensorGameUpdateProcessor jm_isAnySensor_0)
            (begin
            (jreturn (GDGameNeededWithSensorTouchButtonsBuilder.jnew_0)))
            (if (JR.send (TouchScreenFactory.jm_getInstance_0) jm_isMultiTouch_0)
            (begin
            (jreturn (GDGameNeededMultiTouchButtonsBuilder.jnew_0)))
            (begin
            (jreturn (GDGameNeededMultiTouchButtonsBuilder.jnew_0))))))))



