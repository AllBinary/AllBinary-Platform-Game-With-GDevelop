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
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/event/GDExpression.rkt" (GDExpression.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDStandardEvent.rkt"))

(define GDForEachEvent%
  (class GDStandardEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.builtin.GDForEachEvent")
    (field [f_objectsToPickExpression JR.null])
    (field [f_objectsToPickSelected #f])))
(define (GDForEachEvent.jclassValue) GDForEachEvent%)
(JR.registerType "GDForEachEvent" GDForEachEvent%)

(JR.registerClass! GDForEachEvent% GDStandardEvent% #f)

(define (GDForEachEvent.jinit_2 this _type _jsonObject)
  (GDStandardEvent.jinit_2 this _type _jsonObject)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_objectsToPickExpression this (GDExpression.jnew_1 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (JR.set-field! f_objectsToPickSelected this #f))))
(define (GDForEachEvent.jnew_2 _type _jsonObject)
  (JR.clinitChain GDStandardEvent%)
  (define this (new GDForEachEvent% [jclass "GDForEachEvent"]))
  (GDForEachEvent.jinit_2 this _type _jsonObject)
  this)



