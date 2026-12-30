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
(provide (all-defined-out))

(define GDInitialVariables%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDInitialVariables")
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GDInitialVariables.jclassValue) GDInitialVariables%)
(JR.registerType "GDInitialVariables" GDInitialVariables%)

(define GDInitialVariables.jcell_instance 'jnone)
(define (GDInitialVariables.jstatic_instance)
  (when (eq? GDInitialVariables.jcell_instance 'jnone) (set! GDInitialVariables.jcell_instance (GDInitialVariables.jnew_0)))
  GDInitialVariables.jcell_instance)
(define (GDInitialVariables.jsetstatic_instance value) (set! GDInitialVariables.jcell_instance value))

(define (GDInitialVariables.jinit_0 this)
  (void))
(define (GDInitialVariables.jnew_0)
  (define this (new GDInitialVariables% [jclass "GDInitialVariables"]))
  (GDInitialVariables.jinit_0 this)
  this)

(define (GDInitialVariables.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDInitialVariables.jstatic_instance)))))



