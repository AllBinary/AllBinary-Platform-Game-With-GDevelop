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
;; package org.allbinary.graphics.threed.min3d

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PlatformAppShaderResources%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.threed.min3d.PlatformAppShaderResources")
    (define/public (jm_add_0)
    (let ()
      (let/ec jreturn (void))))))
(define (PlatformAppShaderResources.jclassValue) PlatformAppShaderResources%)
(JR.registerType "PlatformAppShaderResources" PlatformAppShaderResources%)

(define PlatformAppShaderResources.jcell_instance 'jnone)
(define (PlatformAppShaderResources.jstatic_instance)
  (when (eq? PlatformAppShaderResources.jcell_instance 'jnone) (set! PlatformAppShaderResources.jcell_instance (PlatformAppShaderResources.jnew_0)))
  PlatformAppShaderResources.jcell_instance)
(define (PlatformAppShaderResources.jsetstatic_instance value) (set! PlatformAppShaderResources.jcell_instance value))

(define (PlatformAppShaderResources.jinit_0 this)
  (void))
(define (PlatformAppShaderResources.jnew_0)
  (define this (new PlatformAppShaderResources% [jclass "PlatformAppShaderResources"]))
  (PlatformAppShaderResources.jinit_0 this)
  this)

(define (PlatformAppShaderResources.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PlatformAppShaderResources.jstatic_instance)))))



