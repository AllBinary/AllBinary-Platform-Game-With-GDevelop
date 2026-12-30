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
;; package org.allbinary.game.layout

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./BaseGDNodeStats.rkt")
(lazy-require ["./CallCountGDNodeStats.rkt" (CallCountGDNodeStats.jnew_0)])
(lazy-require ["./CallStackGDNodeStats.rkt" (CallStackGDNodeStats.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseGDNodeStats.rkt"))

(define GDNodeStatsFactory%
  (class BaseGDNodeStats%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDNodeStatsFactory")
    (field [f_callCountGDNodeStats JR.null])
    (field [f_callStackGDNodeStats JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_callCountGDNodeStats this) jm_reset_0)
        (JR.send (JR.get-field f_callStackGDNodeStats this) jm_reset_0))))
    (define/override (jm_push_2 _index _name)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_callCountGDNodeStats this) jm_push_2 _index _name)
        (JR.send (JR.get-field f_callStackGDNodeStats this) jm_push_2 _index _name))))
    (define/override (jm_log_2 _stringBuilder _anyType)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_callCountGDNodeStats this) jm_log_1 _stringBuilder)
        (JR.send (JR.get-field f_callStackGDNodeStats this) jm_log_2 _stringBuilder _anyType))))))
(define (GDNodeStatsFactory.jclassValue) GDNodeStatsFactory%)
(JR.registerType "GDNodeStatsFactory" GDNodeStatsFactory%)

(JR.registerClass! GDNodeStatsFactory% BaseGDNodeStats% #f)

(define GDNodeStatsFactory.jcell_instance 'jnone)
(define (GDNodeStatsFactory.jstatic_instance)
  (JR.clinitChain BaseGDNodeStats%)
  (when (eq? GDNodeStatsFactory.jcell_instance 'jnone) (set! GDNodeStatsFactory.jcell_instance (BaseGDNodeStats.jnew_0)))
  GDNodeStatsFactory.jcell_instance)
(define (GDNodeStatsFactory.jsetstatic_instance value)
  (JR.clinitChain BaseGDNodeStats%) (set! GDNodeStatsFactory.jcell_instance value))

(define (GDNodeStatsFactory.jinit_0 this)
  (BaseGDNodeStats.jinit_0 this)
    (set-field! f_callCountGDNodeStats this (CallCountGDNodeStats.jnew_0))
    (set-field! f_callStackGDNodeStats this (CallStackGDNodeStats.jnew_0))
  (void))
(define (GDNodeStatsFactory.jnew_0)
  (JR.clinitChain BaseGDNodeStats%)
  (define this (new GDNodeStatsFactory% [jclass "GDNodeStatsFactory"]))
  (GDNodeStatsFactory.jinit_0 this)
  this)

(define (GDNodeStatsFactory.jm_getInstance_0)
  (JR.clinitChain BaseGDNodeStats%)
    (let ()
      (let/ec jreturn
        (jreturn (GDNodeStatsFactory.jstatic_instance)))))



