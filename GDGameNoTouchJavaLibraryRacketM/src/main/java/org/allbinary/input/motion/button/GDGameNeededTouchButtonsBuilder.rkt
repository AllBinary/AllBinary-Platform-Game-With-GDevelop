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

(define GDGameNeededTouchButtonsBuilder%
  (class BaseTouchInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder")
    (field [f_logUtil JR.null])
    (define/public (jm_build_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "build"))))))
(define (GDGameNeededTouchButtonsBuilder.jclassValue) GDGameNeededTouchButtonsBuilder%)
(JR.registerType "GDGameNeededTouchButtonsBuilder" GDGameNeededTouchButtonsBuilder%)

(JR.registerClass! GDGameNeededTouchButtonsBuilder% BaseTouchInput% #f)

(define GDGameNeededTouchButtonsBuilder.jcell_instance 'jnone)
(define (GDGameNeededTouchButtonsBuilder.jstatic_instance)
  (JR.clinitChain BaseTouchInput%)
  (when (eq? GDGameNeededTouchButtonsBuilder.jcell_instance 'jnone) (set! GDGameNeededTouchButtonsBuilder.jcell_instance (GDGameNeededTouchButtonsBuilder.jnew_0)))
  GDGameNeededTouchButtonsBuilder.jcell_instance)
(define (GDGameNeededTouchButtonsBuilder.jsetstatic_instance value)
  (JR.clinitChain BaseTouchInput%) (set! GDGameNeededTouchButtonsBuilder.jcell_instance value))

(define (GDGameNeededTouchButtonsBuilder.jinit_0 this)
  (BaseTouchInput.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (GDGameNeededTouchButtonsBuilder.jnew_0)
  (JR.clinitChain BaseTouchInput%)
  (define this (new GDGameNeededTouchButtonsBuilder% [jclass "GDGameNeededTouchButtonsBuilder"]))
  (GDGameNeededTouchButtonsBuilder.jinit_0 this)
  this)

(define (GDGameNeededTouchButtonsBuilder.jm_getInstance_1 _sensorGameUpdateProcessor)
  (JR.clinitChain BaseTouchInput%)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameNeededTouchButtonsBuilder.jstatic_instance)))))



