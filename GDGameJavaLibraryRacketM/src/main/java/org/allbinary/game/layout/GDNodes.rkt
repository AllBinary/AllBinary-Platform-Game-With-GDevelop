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
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/thread/NullRunnable.rkt" (NullRunnable.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define GDNodes%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDNodes")
    (field [f_runnableList JR.null])
    (define/public (jm_process_0)
    (let ([_gdNode JR.null][_size2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _gdNode JR.null)
        (set! _size2 (JR.send (JR.get-field f_runnableList this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size2)
                (let/ec jcontinue
            (set! _gdNode (JR.send (JR.get-field f_runnableList this) jm_get_1 _index))
            (JR.send (JR.get-field f_currentRunnable _gdNode) jm_run_0))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_clear_0)
    (let ([_gdNode JR.null][_size2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _gdNode JR.null)
        (set! _size2 (JR.send (JR.get-field f_runnableList this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size2)
                (let/ec jcontinue
            (set! _gdNode (JR.send (JR.get-field f_runnableList this) jm_get_1 _index))
            (JR.set-field! f_currentRunnable _gdNode (NullRunnable.jm_getInstance_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (GDNodes.jclassValue) GDNodes%)
(JR.registerType "GDNodes" GDNodes%)

(define (GDNodes.jinit_0 this)
    (set-field! f_runnableList this (BasicArrayListD.jnew_0))
  (void))
(define (GDNodes.jnew_0)
  (define this (new GDNodes% [jclass "GDNodes"]))
  (GDNodes.jinit_0 this)
  this)



