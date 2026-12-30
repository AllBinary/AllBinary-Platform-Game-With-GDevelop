#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDIncludeConfigFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.builtin.GDIncludeConfigFactory")
    (field [f_INCLUDE_ALL 0])
    (field [f_INCLUDE_EVENTS_GROUP 0])))
(define (GDIncludeConfigFactory.jclassValue) GDIncludeConfigFactory%)
(JR.registerType "GDIncludeConfigFactory" GDIncludeConfigFactory%)

(define GDIncludeConfigFactory.jcell_instance 'jnone)
(define (GDIncludeConfigFactory.jstatic_instance)
  (when (eq? GDIncludeConfigFactory.jcell_instance 'jnone) (set! GDIncludeConfigFactory.jcell_instance (GDIncludeConfigFactory.jnew_0)))
  GDIncludeConfigFactory.jcell_instance)
(define (GDIncludeConfigFactory.jsetstatic_instance value) (set! GDIncludeConfigFactory.jcell_instance value))

(define (GDIncludeConfigFactory.jinit_0 this)
    (set-field! f_INCLUDE_ALL this 0)
    (set-field! f_INCLUDE_EVENTS_GROUP this 1)
  (void))
(define (GDIncludeConfigFactory.jnew_0)
  (define this (new GDIncludeConfigFactory% [jclass "GDIncludeConfigFactory"]))
  (GDIncludeConfigFactory.jinit_0 this)
  this)

(define (GDIncludeConfigFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDIncludeConfigFactory.jstatic_instance)))))



