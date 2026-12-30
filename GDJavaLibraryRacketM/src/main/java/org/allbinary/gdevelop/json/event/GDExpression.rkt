#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDExpression%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.GDExpression")
    (field [f_plainString JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_plainString this)))))))
(define (GDExpression.jclassValue) GDExpression%)
(JR.registerType "GDExpression" GDExpression%)

(define (GDExpression.jinit_1 this _plainString)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_plainString this _plainString))))
(define (GDExpression.jnew_1 _plainString)
  (define this (new GDExpression% [jclass "GDExpression"]))
  (GDExpression.jinit_1 this _plainString)
  this)



