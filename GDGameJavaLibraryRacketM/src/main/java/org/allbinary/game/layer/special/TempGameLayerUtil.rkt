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
;; package org.allbinary.game.layer.special

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TempGameLayerUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.TempGameLayerUtil")
    (field [f_gameLayerArray JR.null])
    (define/public (jm_clear_0)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index 5)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_gameLayerArray this) _index JR.null))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_clear2_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_clear_0))))))
(define (TempGameLayerUtil.jclassValue) TempGameLayerUtil%)
(JR.registerType "TempGameLayerUtil" TempGameLayerUtil%)

(define TempGameLayerUtil.jcell_instance 'jnone)
(define (TempGameLayerUtil.jstatic_instance)
  (when (eq? TempGameLayerUtil.jcell_instance 'jnone) (set! TempGameLayerUtil.jcell_instance (TempGameLayerUtil.jnew_0)))
  TempGameLayerUtil.jcell_instance)
(define (TempGameLayerUtil.jsetstatic_instance value) (set! TempGameLayerUtil.jcell_instance value))

(define (TempGameLayerUtil.jinit_0 this)
    (set-field! f_gameLayerArray this (JR.newArray JR.null 5))
  (void))
(define (TempGameLayerUtil.jnew_0)
  (define this (new TempGameLayerUtil% [jclass "TempGameLayerUtil"]))
  (TempGameLayerUtil.jinit_0 this)
  this)

(define (TempGameLayerUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TempGameLayerUtil.jstatic_instance)))))



