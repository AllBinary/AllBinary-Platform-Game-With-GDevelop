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
;; package org.allbinary.logic.system.security.licensing

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./AbeClientInformation.rkt")
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo.rkt" (GDGameSoftwareInfo.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AbeClientInformation.rkt"))

(define GDGamePCClientInformation%
  (class AbeClientInformation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.GDGamePCClientInformation")))
(define (GDGamePCClientInformation.jclassValue) GDGamePCClientInformation%)
(JR.registerType "GDGamePCClientInformation" GDGamePCClientInformation%)

(JR.registerClass! GDGamePCClientInformation% AbeClientInformation% #f)

(define GDGamePCClientInformation.jcell_instance 'jnone)
(define (GDGamePCClientInformation.jstatic_instance)
  (JR.clinitChain AbeClientInformation%)
  (when (eq? GDGamePCClientInformation.jcell_instance 'jnone) (set! GDGamePCClientInformation.jcell_instance (GDGamePCClientInformation.jnew_0)))
  GDGamePCClientInformation.jcell_instance)
(define (GDGamePCClientInformation.jsetstatic_instance value)
  (JR.clinitChain AbeClientInformation%) (set! GDGamePCClientInformation.jcell_instance value))

(define GDGamePCClientInformation.jcell_PC_DESC 'jnone)
(define (GDGamePCClientInformation.jstatic_PC_DESC)
  (when (eq? GDGamePCClientInformation.jcell_PC_DESC 'jnone) (set! GDGamePCClientInformation.jcell_PC_DESC "PC"))
  GDGamePCClientInformation.jcell_PC_DESC)
(define (GDGamePCClientInformation.jsetstatic_PC_DESC value)
  (JR.clinitChain AbeClientInformation%) (set! GDGamePCClientInformation.jcell_PC_DESC value))

(define (GDGamePCClientInformation.jinit_0 this)
  (AbeClientInformation.jinit_4 this (JR.concat (JR.send (GDGameSoftwareInfo.jm_getInstance_0) jm_getName_0) (GDGamePCClientInformation.jstatic_PC_DESC)) (JR.send (GDGameSoftwareInfo.jm_getInstance_0) jm_getVersion_0) (JR.concat (JR.concat (JR.concat (JR.send (GDGameSoftwareInfo.jm_getInstance_0) jm_getName_0) (GDGamePCClientInformation.jstatic_PC_DESC)) (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) (JR.send (GDGameSoftwareInfo.jm_getInstance_0) jm_getVersion_0)) (JR.send (GDGameSoftwareInfo.jm_getInstance_0) jm_toShortString_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (GDGamePCClientInformation.jnew_0)
  (JR.clinitChain AbeClientInformation%)
  (define this (new GDGamePCClientInformation% [jclass "GDGamePCClientInformation"]))
  (GDGamePCClientInformation.jinit_0 this)
  this)



