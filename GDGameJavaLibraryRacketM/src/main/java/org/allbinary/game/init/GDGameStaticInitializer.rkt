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
  "./CommonGameInitialization.rkt")
(provide (all-defined-out))
(provide (all-from-out "./CommonGameInitialization.rkt"))

(define GDGameStaticInitializer%
  (class CommonGameInitialization%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.GDGameStaticInitializer")
    (define/override (jm_initGame_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GDGameStaticInitializer.jclassValue) GDGameStaticInitializer%)
(JR.registerType "GDGameStaticInitializer" GDGameStaticInitializer%)

(JR.registerClass! GDGameStaticInitializer% CommonGameInitialization% #f)

(define (GDGameStaticInitializer.jinit_2 this _resourceInitializationArray _portion)
  (CommonGameInitialization.jinit_2 this _resourceInitializationArray _portion)
    (let ()
      (let/ec jreturn
        (void))))
(define (GDGameStaticInitializer.jnew_2 _resourceInitializationArray _portion)
  (JR.clinitChain CommonGameInitialization%)
  (define this (new GDGameStaticInitializer% [jclass "GDGameStaticInitializer"]))
  (GDGameStaticInitializer.jinit_2 this _resourceInitializationArray _portion)
  this)



