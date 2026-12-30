#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.layer.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDFormInputProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.form.GDFormInputProcessor")
    (define/public (jm_append_1 _gdFormInput)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_open_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_close_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GDFormInputProcessor.jclassValue) GDFormInputProcessor%)
(JR.registerType "GDFormInputProcessor" GDFormInputProcessor%)

(define GDFormInputProcessor.jcell_instance 'jnone)
(define (GDFormInputProcessor.jstatic_instance)
  (when (eq? GDFormInputProcessor.jcell_instance 'jnone) (set! GDFormInputProcessor.jcell_instance (GDFormInputProcessor.jnew_0)))
  GDFormInputProcessor.jcell_instance)
(define (GDFormInputProcessor.jsetstatic_instance value) (set! GDFormInputProcessor.jcell_instance value))

(define (GDFormInputProcessor.jinit_0 this)
  (void))
(define (GDFormInputProcessor.jnew_0)
  (define this (new GDFormInputProcessor% [jclass "GDFormInputProcessor"]))
  (GDFormInputProcessor.jinit_0 this)
  this)

(define (GDFormInputProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDFormInputProcessor.jstatic_instance)))))



