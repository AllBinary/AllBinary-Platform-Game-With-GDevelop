#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.project

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GDProjectBehavior%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.project.GDProjectBehavior")
    (field [f_type JR.null])))
(define (GDProjectBehavior.jclassValue) GDProjectBehavior%)
(JR.registerType "GDProjectBehavior" GDProjectBehavior%)

(define GDProjectBehavior.jcell_NULL_GDBEHAVIOR 'jnone)
(define (GDProjectBehavior.jstatic_NULL_GDBEHAVIOR)
  (when (eq? GDProjectBehavior.jcell_NULL_GDBEHAVIOR 'jnone) (set! GDProjectBehavior.jcell_NULL_GDBEHAVIOR (GDProjectBehavior.jnew_1 (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))))
  GDProjectBehavior.jcell_NULL_GDBEHAVIOR)
(define (GDProjectBehavior.jsetstatic_NULL_GDBEHAVIOR value) (set! GDProjectBehavior.jcell_NULL_GDBEHAVIOR value))

(define (GDProjectBehavior.jinit_1 this _type)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_type this _type))))
(define (GDProjectBehavior.jnew_1 _type)
  (define this (new GDProjectBehavior% [jclass "GDProjectBehavior"]))
  (GDProjectBehavior.jinit_1 this _type)
  this)



