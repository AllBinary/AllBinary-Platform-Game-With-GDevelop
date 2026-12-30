#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.project

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GDProjectBehaviorsSharedData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData")
    (field [f_type JR.null])))
(define (GDProjectBehaviorsSharedData.jclassValue) GDProjectBehaviorsSharedData%)
(JR.registerType "GDProjectBehaviorsSharedData" GDProjectBehaviorsSharedData%)

(define GDProjectBehaviorsSharedData.jcell_NULL_GDBEHAVIORSHAREDDATA 'jnone)
(define (GDProjectBehaviorsSharedData.jstatic_NULL_GDBEHAVIORSHAREDDATA)
  (when (eq? GDProjectBehaviorsSharedData.jcell_NULL_GDBEHAVIORSHAREDDATA 'jnone) (set! GDProjectBehaviorsSharedData.jcell_NULL_GDBEHAVIORSHAREDDATA (GDProjectBehaviorsSharedData.jnew_1 (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))))
  GDProjectBehaviorsSharedData.jcell_NULL_GDBEHAVIORSHAREDDATA)
(define (GDProjectBehaviorsSharedData.jsetstatic_NULL_GDBEHAVIORSHAREDDATA value) (set! GDProjectBehaviorsSharedData.jcell_NULL_GDBEHAVIORSHAREDDATA value))

(define (GDProjectBehaviorsSharedData.jinit_1 this _type)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_type this _type))))
(define (GDProjectBehaviorsSharedData.jnew_1 _type)
  (define this (new GDProjectBehaviorsSharedData% [jclass "GDProjectBehaviorsSharedData"]))
  (GDProjectBehaviorsSharedData.jinit_1 this _type)
  this)



