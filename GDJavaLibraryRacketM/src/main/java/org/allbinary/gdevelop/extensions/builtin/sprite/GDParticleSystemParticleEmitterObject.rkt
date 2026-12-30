#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.sprite

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/gdevelop/json/GDObject.rkt")
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/gdevelop/json/GDObject.rkt"))

(define GDParticleSystemParticleEmitterObject%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject")))
(define (GDParticleSystemParticleEmitterObject.jclassValue) GDParticleSystemParticleEmitterObject%)
(JR.registerType "GDParticleSystemParticleEmitterObject" GDParticleSystemParticleEmitterObject%)

(JR.registerClass! GDParticleSystemParticleEmitterObject% GDObject% #f)

(define (GDParticleSystemParticleEmitterObject.jinit_2 this _type _jsonObject)
  (GDObject.jinit_2 this _type _jsonObject)
    (let ([_projectStrings JR.null])
      (let/ec jreturn
        (void)
        (set! _projectStrings (GDProjectStrings.jm_getInstance_0)))))
(define (GDParticleSystemParticleEmitterObject.jnew_2 _type _jsonObject)
  (JR.clinitChain GDObject%)
  (define this (new GDParticleSystemParticleEmitterObject% [jclass "GDParticleSystemParticleEmitterObject"]))
  (GDParticleSystemParticleEmitterObject.jinit_2 this _type _jsonObject)
  this)



