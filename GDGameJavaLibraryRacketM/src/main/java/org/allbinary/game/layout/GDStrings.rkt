#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
(provide (all-defined-out))

(define GDStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDStrings")
    (field [f_CANVAS_NEW JR.null])
    (field [f_SCENE_NEW JR.null])
    (field [f_LONG_RUNNING_WHILE_LOOP JR.null])))
(define (GDStrings.jclassValue) GDStrings%)
(JR.registerType "GDStrings" GDStrings%)

(define GDStrings.jcell_instance 'jnone)
(define (GDStrings.jstatic_instance)
  (when (eq? GDStrings.jcell_instance 'jnone) (set! GDStrings.jcell_instance (GDStrings.jnew_0)))
  GDStrings.jcell_instance)
(define (GDStrings.jsetstatic_instance value) (set! GDStrings.jcell_instance value))

(define (GDStrings.jinit_0 this)
    (set-field! f_CANVAS_NEW this "Canvas is to new to process this action: ")
    (set-field! f_SCENE_NEW this "Scene is to new to process this action: ")
    (set-field! f_LONG_RUNNING_WHILE_LOOP this " Long Running While Loop: ")
  (void))
(define (GDStrings.jnew_0)
  (define this (new GDStrings% [jclass "GDStrings"]))
  (GDStrings.jinit_0 this)
  this)

(define (GDStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDStrings.jstatic_instance)))))



