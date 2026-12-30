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
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GDVariableNameUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDVariableNameUtil")
    (field [f_NOT_FOUND JR.null])
    (define/public (jm_convert_2 jp1 jp2)
      (cond
        [(and (exact-integer? jp1) #t)
         ((lambda (_old _value)
    (let ()
      (let/ec jreturn
        (jreturn (if (real? _value) (JR.i32 (JR.toIntegral _value)) _old))))) jp1 jp2)]
        [(and (exact-integer? jp1) #t)
         ((lambda (_old _value)
    (let ()
      (let/ec jreturn
        (jreturn (if (real? _value) (JR.i64 (JR.toIntegral _value)) _old))))) jp1 jp2)]
        [(and (real? jp1) #t)
         ((lambda (_old _value)
    (let ()
      (let/ec jreturn
        (jreturn (if (real? _value) (JR.toDouble _value) _old))))) jp1 jp2)]
        [(and (real? jp1) #t)
         ((lambda (_old _value)
    (let ()
      (let/ec jreturn
        (jreturn (if (real? _value) (JR.toDouble _value) _old))))) jp1 jp2)]
        [(and (or (JR.null? jp1) (string? jp1)) #t)
         ((lambda (_old _value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.toString _value))))) jp1 jp2)]
        [else
         ((lambda (_old _value)
    (let ()
      (let/ec jreturn
        (jreturn (if (boolean? _value) _value _old))))) jp1 jp2)]))
    (define/public (jm_arrayValue_2 _current _value)
    (let ()
      (let/ec jreturn
        (when (and (not (JR.null? _value)) (eq? (JR.javaClass _current) (JR.javaClass _value)))
            (begin
            (jreturn _value)))
        (jreturn _current))))))
(define (GDVariableNameUtil.jclassValue) GDVariableNameUtil%)
(JR.registerType "GDVariableNameUtil" GDVariableNameUtil%)

(define GDVariableNameUtil.jcell_instance 'jnone)
(define (GDVariableNameUtil.jstatic_instance)
  (when (eq? GDVariableNameUtil.jcell_instance 'jnone) (set! GDVariableNameUtil.jcell_instance (GDVariableNameUtil.jnew_0)))
  GDVariableNameUtil.jcell_instance)
(define (GDVariableNameUtil.jsetstatic_instance value) (set! GDVariableNameUtil.jcell_instance value))

(define (GDVariableNameUtil.jinit_0 this)
    (set-field! f_NOT_FOUND this (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
    (let ()
      (let/ec jreturn (void))))
(define (GDVariableNameUtil.jnew_0)
  (define this (new GDVariableNameUtil% [jclass "GDVariableNameUtil"]))
  (GDVariableNameUtil.jinit_0 this)
  this)

(define (GDVariableNameUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDVariableNameUtil.jstatic_instance)))))



