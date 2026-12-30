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
  "./ClientInformationFactory.rkt")
(lazy-require ["./GDGamePCClientInformation.rkt" (GDGamePCClientInformation.jstatic_instance)])
(provide (all-defined-out))
(provide (all-from-out "./ClientInformationFactory.rkt"))

(define GDGameClientInformationInterfaceFactory%
  (class ClientInformationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory")
    (define/override (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDGamePCClientInformation.jstatic_instance)))))))
(define (GDGameClientInformationInterfaceFactory.jclassValue) GDGameClientInformationInterfaceFactory%)
(JR.registerType "GDGameClientInformationInterfaceFactory" GDGameClientInformationInterfaceFactory%)

(JR.registerClass! GDGameClientInformationInterfaceFactory% ClientInformationFactory% #f)

(define GDGameClientInformationInterfaceFactory.jcell_instance 'jnone)
(define (GDGameClientInformationInterfaceFactory.jstatic_instance)
  (JR.clinitChain ClientInformationFactory%)
  (when (eq? GDGameClientInformationInterfaceFactory.jcell_instance 'jnone) (set! GDGameClientInformationInterfaceFactory.jcell_instance (GDGameClientInformationInterfaceFactory.jnew_0)))
  GDGameClientInformationInterfaceFactory.jcell_instance)
(define (GDGameClientInformationInterfaceFactory.jsetstatic_instance value)
  (JR.clinitChain ClientInformationFactory%) (set! GDGameClientInformationInterfaceFactory.jcell_instance value))

(define (GDGameClientInformationInterfaceFactory.jinit_0 this)
  (ClientInformationFactory.jinit_0 this)
  (void))
(define (GDGameClientInformationInterfaceFactory.jnew_0)
  (JR.clinitChain ClientInformationFactory%)
  (define this (new GDGameClientInformationInterfaceFactory% [jclass "GDGameClientInformationInterfaceFactory"]))
  (GDGameClientInformationInterfaceFactory.jinit_0 this)
  this)

(define (GDGameClientInformationInterfaceFactory.jm_getFactoryInstance_0)
  (JR.clinitChain ClientInformationFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameClientInformationInterfaceFactory.jstatic_instance)))))



