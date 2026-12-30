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
;; package org.allbinary.game.combat.destroy

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./DestroyableSimpleBehavior.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./DestroyableSimpleBehavior.rkt"))

(define GDDestroyableSimpleBehavior%
  (class DestroyableSimpleBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior")
    (field [f_logUtil JR.null])
    (define/override (jm_setDestroyed_1 _destroyed)
    (let ()
      (let/ec jreturn
        (super jm_setDestroyed_1 _destroyed))))))
(define (GDDestroyableSimpleBehavior.jclassValue) GDDestroyableSimpleBehavior%)
(JR.registerType "GDDestroyableSimpleBehavior" GDDestroyableSimpleBehavior%)

(JR.registerClass! GDDestroyableSimpleBehavior% DestroyableSimpleBehavior% #f)

(define (GDDestroyableSimpleBehavior.jinit_1 this _ownerLayer)
  (DestroyableSimpleBehavior.jinit_1 this _ownerLayer)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (GDDestroyableSimpleBehavior.jnew_1 _ownerLayer)
  (JR.clinitChain DestroyableSimpleBehavior%)
  (define this (new GDDestroyableSimpleBehavior% [jclass "GDDestroyableSimpleBehavior"]))
  (GDDestroyableSimpleBehavior.jinit_1 this _ownerLayer)
  this)



