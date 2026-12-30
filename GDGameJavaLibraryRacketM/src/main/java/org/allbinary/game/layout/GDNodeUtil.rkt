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
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDNode.rkt" (GDNode.jnew_1)])
(lazy-require ["./GDNodes.rkt" (GDNodes.jnew_0)])
(provide (all-defined-out))

(define GDNodeUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDNodeUtil")
    (field [f_NULL_GDNODE JR.null])
    (field [f_gdNodesList JR.null])
    (define/public (jm_getOrCreateInstance_1 _index)
    (let ()
      (let/ec jreturn
        (let/ec jbreak (let jloop () (when (> _index (JR.i32 (- (JR.send (JR.get-field f_gdNodesList this) jm_size_0) 1)))
                (let/ec jcontinue
            (JR.send (JR.get-field f_gdNodesList this) jm_add_1 (GDNodes.jnew_0))) (jloop))))
        (jreturn (JR.send (JR.get-field f_gdNodesList this) jm_get_1 _index)))))))
(define (GDNodeUtil.jclassValue) GDNodeUtil%)
(JR.registerType "GDNodeUtil" GDNodeUtil%)

(define GDNodeUtil.jcell_instance 'jnone)
(define (GDNodeUtil.jstatic_instance)
  (when (eq? GDNodeUtil.jcell_instance 'jnone) (set! GDNodeUtil.jcell_instance (GDNodeUtil.jnew_0)))
  GDNodeUtil.jcell_instance)
(define (GDNodeUtil.jsetstatic_instance value) (set! GDNodeUtil.jcell_instance value))

(define (GDNodeUtil.jinit_0 this)
    (set-field! f_NULL_GDNODE this (GDNode.jnew_1 (Integer.jstatic_MIN_VALUE)))
    (set-field! f_gdNodesList this (BasicArrayListD.jnew_0))
  (void))
(define (GDNodeUtil.jnew_0)
  (define this (new GDNodeUtil% [jclass "GDNodeUtil"]))
  (GDNodeUtil.jinit_0 this)
  this)

(define (GDNodeUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDNodeUtil.jstatic_instance)))))



