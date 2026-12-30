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
;; package org.allbinary.game.resource

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/init/GDGameResourceInitialization.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/init/GDGameResourceInitialization.rkt"))

(define GDGameJ2MEResourceInitialization%
  (class GDGameResourceInitialization%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.resource.GDGameJ2MEResourceInitialization")
    (define/override (jm_init_0)
    (let ()
      (let/ec jreturn
        (super jm_init_0))))))
(define (GDGameJ2MEResourceInitialization.jclassValue) GDGameJ2MEResourceInitialization%)
(JR.registerType "GDGameJ2MEResourceInitialization" GDGameJ2MEResourceInitialization%)

(JR.registerClass! GDGameJ2MEResourceInitialization% GDGameResourceInitialization% #f)

(define (GDGameJ2MEResourceInitialization.jinit_0 this)
  (GDGameResourceInitialization.jinit_0 this)
  (void))
(define (GDGameJ2MEResourceInitialization.jnew_0)
  (JR.clinitChain GDGameResourceInitialization%)
  (define this (new GDGameJ2MEResourceInitialization% [jclass "GDGameJ2MEResourceInitialization"]))
  (GDGameJ2MEResourceInitialization.jinit_0 this)
  this)



