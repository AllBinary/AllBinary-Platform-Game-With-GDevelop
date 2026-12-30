#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.rkt")
(lazy-require ["../../../../org/allbinary/gdevelop/project/GDProjectBehavior.rkt" (GDProjectBehavior.jstatic_NULL_GDBEHAVIOR)])
(lazy-require ["../../../../org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.rkt" (GDProjectBehaviorsSharedData.jstatic_NULL_GDBEHAVIORSHAREDDATA)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.rkt"))

(define GDPlatformExtension%
  (class GDBehaviorMetadata%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.GDPlatformExtension")
    (field [f_NAMESPACE_SEP JR.null])))
(define (GDPlatformExtension.jclassValue) GDPlatformExtension%)
(JR.registerType "GDPlatformExtension" GDPlatformExtension%)

(JR.registerClass! GDPlatformExtension% GDBehaviorMetadata% #f)

(define GDPlatformExtension.jcell_instance 'jnone)
(define (GDPlatformExtension.jstatic_instance)
  (JR.clinitChain GDBehaviorMetadata%)
  (when (eq? GDPlatformExtension.jcell_instance 'jnone) (set! GDPlatformExtension.jcell_instance (GDPlatformExtension.jnew_0)))
  GDPlatformExtension.jcell_instance)
(define (GDPlatformExtension.jsetstatic_instance value)
  (JR.clinitChain GDBehaviorMetadata%) (set! GDPlatformExtension.jcell_instance value))

(define (GDPlatformExtension.jinit_0 this)
  (GDBehaviorMetadata.jinit_10 this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (GDProjectBehavior.jstatic_NULL_GDBEHAVIOR) (GDProjectBehaviorsSharedData.jstatic_NULL_GDBEHAVIORSHAREDDATA))
    (set-field! f_NAMESPACE_SEP this "::")
    (let ()
      (let/ec jreturn
        (void))))
(define (GDPlatformExtension.jnew_0)
  (JR.clinitChain GDBehaviorMetadata%)
  (define this (new GDPlatformExtension% [jclass "GDPlatformExtension"]))
  (GDPlatformExtension.jinit_0 this)
  this)

(define (GDPlatformExtension.jm_getInstance_0)
  (JR.clinitChain GDBehaviorMetadata%)
    (let ()
      (let/ec jreturn
        (jreturn (GDPlatformExtension.jstatic_instance)))))



