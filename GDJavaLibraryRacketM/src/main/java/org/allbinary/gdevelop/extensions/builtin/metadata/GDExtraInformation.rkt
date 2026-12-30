#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.metadata

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GDExtraInformation%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.metadata.GDExtraInformation")
    (field [f_type JR.null])
    (define/public (jm_setManipulatedType_1 _type)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_type this _type))))))
(define (GDExtraInformation.jclassValue) GDExtraInformation%)
(JR.registerType "GDExtraInformation" GDExtraInformation%)

(define (GDExtraInformation.jinit_0 this)
    (set-field! f_type this (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))
  (void))
(define (GDExtraInformation.jnew_0)
  (define this (new GDExtraInformation% [jclass "GDExtraInformation"]))
  (GDExtraInformation.jinit_0 this)
  this)



