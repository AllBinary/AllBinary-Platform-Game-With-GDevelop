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
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/input/motion/button/BaseTouchInput.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/input/motion/button/BaseTouchInput.rkt"))

(define GDGameTouchButtonsBuilder%
  (class BaseTouchInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder")
    (field [f_logUtil JR.null])
    (define/public (jm_build_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "build"))))))
(define (GDGameTouchButtonsBuilder.jclassValue) GDGameTouchButtonsBuilder%)
(JR.registerType "GDGameTouchButtonsBuilder" GDGameTouchButtonsBuilder%)

(JR.registerClass! GDGameTouchButtonsBuilder% BaseTouchInput% #f)

(define GDGameTouchButtonsBuilder.jcell_instance 'jnone)
(define (GDGameTouchButtonsBuilder.jstatic_instance)
  (JR.clinitChain BaseTouchInput%)
  (when (eq? GDGameTouchButtonsBuilder.jcell_instance 'jnone) (set! GDGameTouchButtonsBuilder.jcell_instance (GDGameTouchButtonsBuilder.jnew_0)))
  GDGameTouchButtonsBuilder.jcell_instance)
(define (GDGameTouchButtonsBuilder.jsetstatic_instance value)
  (JR.clinitChain BaseTouchInput%) (set! GDGameTouchButtonsBuilder.jcell_instance value))

(define (GDGameTouchButtonsBuilder.jinit_0 this)
  (BaseTouchInput.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (GDGameTouchButtonsBuilder.jnew_0)
  (JR.clinitChain BaseTouchInput%)
  (define this (new GDGameTouchButtonsBuilder% [jclass "GDGameTouchButtonsBuilder"]))
  (GDGameTouchButtonsBuilder.jinit_0 this)
  this)

(define (GDGameTouchButtonsBuilder.jm_getInstance_1 _sensorGameUpdateProcessor)
  (JR.clinitChain BaseTouchInput%)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameTouchButtonsBuilder.jstatic_instance)))))



