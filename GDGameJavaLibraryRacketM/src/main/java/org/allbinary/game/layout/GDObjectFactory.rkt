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

(define GDObjectFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDObjectFactory")
    (define/public (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (GDObjectFactory.jclassValue) GDObjectFactory%)
(JR.registerType "GDObjectFactory" GDObjectFactory%)

(define (GDObjectFactory.jinit_0 this)
  (void))
(define (GDObjectFactory.jnew_0)
  (define this (new GDObjectFactory% [jclass "GDObjectFactory"]))
  (GDObjectFactory.jinit_0 this)
  this)



