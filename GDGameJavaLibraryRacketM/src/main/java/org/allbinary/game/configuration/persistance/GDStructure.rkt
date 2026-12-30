#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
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
;; package org.allbinary.game.configuration.persistance

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDStructure%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.persistance.GDStructure")
    (field [f_Size 0])
    (define/public (jm_getJSONType_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_toJSONAsString_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (GDStructure.jclassValue) GDStructure%)
(JR.registerType "GDStructure" GDStructure%)

(define GDStructure.jcell_instance 'jnone)
(define (GDStructure.jstatic_instance)
  (when (eq? GDStructure.jcell_instance 'jnone) (set! GDStructure.jcell_instance (GDStructure.jnew_0)))
  GDStructure.jcell_instance)
(define (GDStructure.jsetstatic_instance value) (set! GDStructure.jcell_instance value))

(define (GDStructure.jinit_0 this)
    (set-field! f_Size this (JR.i32 (- 1)))
  (void))
(define (GDStructure.jnew_0)
  (define this (new GDStructure% [jclass "GDStructure"]))
  (GDStructure.jinit_0 this)
  this)

(define (GDStructure.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDStructure.jstatic_instance)))))



