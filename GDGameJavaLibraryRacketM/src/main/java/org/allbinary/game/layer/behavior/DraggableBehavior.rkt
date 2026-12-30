#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.game.layer.behavior

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./GDBehavior.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GDBehavior.rkt"))

(define DraggableBehavior%
  (class GDBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.behavior.DraggableBehavior")
    (define/override (jm_process_3 _gameLayerList _index _graphics)
    (let ()
      (let/ec jreturn
        (jreturn #f))))))
(define (DraggableBehavior.jclassValue) DraggableBehavior%)
(JR.registerType "DraggableBehavior" DraggableBehavior%)

(JR.registerClass! DraggableBehavior% GDBehavior% #f)

(define DraggableBehavior.jcell_instance 'jnone)
(define (DraggableBehavior.jstatic_instance)
  (JR.clinitChain GDBehavior%)
  (when (eq? DraggableBehavior.jcell_instance 'jnone) (set! DraggableBehavior.jcell_instance (DraggableBehavior.jnew_0)))
  DraggableBehavior.jcell_instance)
(define (DraggableBehavior.jsetstatic_instance value)
  (JR.clinitChain GDBehavior%) (set! DraggableBehavior.jcell_instance value))

(define (DraggableBehavior.jinit_0 this)
  (GDBehavior.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DraggableBehavior.jnew_0)
  (JR.clinitChain GDBehavior%)
  (define this (new DraggableBehavior% [jclass "DraggableBehavior"]))
  (DraggableBehavior.jinit_0 this)
  this)

(define (DraggableBehavior.jm_getInstance_0)
  (JR.clinitChain GDBehavior%)
    (let ()
      (let/ec jreturn
        (jreturn (DraggableBehavior.jstatic_instance)))))



