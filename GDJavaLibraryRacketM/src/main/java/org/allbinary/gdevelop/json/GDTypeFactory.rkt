#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GDTypeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDTypeFactory")
    (field [f_STRING JR.null])
    (field [f_NUMBER JR.null])
    (field [f_BOOLEAN JR.null])
    (field [f_STRUCTURE JR.null])
    (field [f_ARRAY JR.null])
    (define/public (jm_get_1 _type)
    (let ()
      (let/ec jreturn
        (if (eq? (JR.compareTo (JR.get-field f_STRING this) _type) 0)
            (begin
            (jreturn (JR.get-field f_STRING this)))
            (if (eq? (JR.compareTo (JR.get-field f_NUMBER this) _type) 0)
            (begin
            (jreturn (JR.get-field f_NUMBER this)))
            (if (eq? (JR.compareTo (JR.get-field f_BOOLEAN this) _type) 0)
            (begin
            (jreturn (JR.get-field f_BOOLEAN this)))
            (if (eq? (JR.compareTo (JR.get-field f_STRUCTURE this) _type) 0)
            (begin
            (jreturn (JR.get-field f_STRUCTURE this)))
            (when (eq? (JR.compareTo (JR.get-field f_ARRAY this) _type) 0)
            (begin
            (jreturn (JR.get-field f_ARRAY this))))))))
        (jreturn (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0))))))
    (define/public (jm_isPrimitive_1 _type)
    (let ()
      (let/ec jreturn
        (if (eq? (JR.get-field f_STRING this) _type)
            (begin
            (jreturn #t))
            (if (eq? (JR.get-field f_NUMBER this) _type)
            (begin
            (jreturn #t))
            (when (eq? (JR.get-field f_BOOLEAN this) _type)
            (begin
            (jreturn #t)))))
        (jreturn #f))))))
(define (GDTypeFactory.jclassValue) GDTypeFactory%)
(JR.registerType "GDTypeFactory" GDTypeFactory%)

(define GDTypeFactory.jcell_instance 'jnone)
(define (GDTypeFactory.jstatic_instance)
  (when (eq? GDTypeFactory.jcell_instance 'jnone) (set! GDTypeFactory.jcell_instance (GDTypeFactory.jnew_0)))
  GDTypeFactory.jcell_instance)
(define (GDTypeFactory.jsetstatic_instance value) (set! GDTypeFactory.jcell_instance value))

(define (GDTypeFactory.jinit_0 this)
    (set-field! f_STRING this "String")
    (set-field! f_NUMBER this "Number")
    (set-field! f_BOOLEAN this "Boolean")
    (set-field! f_STRUCTURE this "Structure")
    (set-field! f_ARRAY this "Array")
  (void))
(define (GDTypeFactory.jnew_0)
  (define this (new GDTypeFactory% [jclass "GDTypeFactory"]))
  (GDTypeFactory.jinit_0 this)
  this)

(define (GDTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDTypeFactory.jstatic_instance)))))



