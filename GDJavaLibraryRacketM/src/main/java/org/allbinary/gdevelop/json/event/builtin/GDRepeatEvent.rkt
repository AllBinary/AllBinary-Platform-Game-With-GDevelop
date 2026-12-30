#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./GDStandardEvent.rkt")
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/event/GDExpression.rkt" (GDExpression.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./GDStandardEvent.rkt"))

(define GDRepeatEvent%
  (class GDStandardEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.builtin.GDRepeatEvent")
    (field [f_repeatNumberExpression JR.null])
    (field [f_repeatNumberExpressionSelected #f])))
(define (GDRepeatEvent.jclassValue) GDRepeatEvent%)
(JR.registerType "GDRepeatEvent" GDRepeatEvent%)

(JR.registerClass! GDRepeatEvent% GDStandardEvent% #f)

(define (GDRepeatEvent.jinit_2 this _type _jsonObject)
  (GDStandardEvent.jinit_2 this _type _jsonObject)
    
    (set-field! f_repeatNumberExpressionSelected this #f)
    (let ([_gdProjectStrings JR.null])
      (let/ec jreturn
        (void)
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_repeatNumberExpression this (GDExpression.jnew_1 (JR.send _jsonObject jm_getString_1 (JR.get-field f_REPEAT_EXPRESSION _gdProjectStrings)))))))
(define (GDRepeatEvent.jnew_2 _type _jsonObject)
  (JR.clinitChain GDStandardEvent%)
  (define this (new GDRepeatEvent% [jclass "GDRepeatEvent"]))
  (GDRepeatEvent.jinit_2 this _type _jsonObject)
  this)



