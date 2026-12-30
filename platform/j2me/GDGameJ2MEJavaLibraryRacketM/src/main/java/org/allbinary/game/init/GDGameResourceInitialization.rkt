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
;; package org.allbinary.game.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/resource/ResourceInitialization.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/resource/ResourceInitialization.rkt"))

(define GDGameResourceInitialization%
  (class ResourceInitialization%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.GDGameResourceInitialization")
    (define/override (jm_init_0)
    (let ()
      (let/ec jreturn
        (super jm_init_0))))))
(define (GDGameResourceInitialization.jclassValue) GDGameResourceInitialization%)
(JR.registerType "GDGameResourceInitialization" GDGameResourceInitialization%)

(JR.registerClass! GDGameResourceInitialization% ResourceInitialization% #f)

(define (GDGameResourceInitialization.jinit_0 this)
  (ResourceInitialization.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GDGameResourceInitialization.jnew_0)
  (JR.clinitChain ResourceInitialization%)
  (define this (new GDGameResourceInitialization% [jclass "GDGameResourceInitialization"]))
  (GDGameResourceInitialization.jinit_0 this)
  this)



