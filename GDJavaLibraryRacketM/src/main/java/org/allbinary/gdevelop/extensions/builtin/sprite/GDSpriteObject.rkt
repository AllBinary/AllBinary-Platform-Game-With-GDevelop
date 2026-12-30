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
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDAnimation.rkt" (GDAnimation.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/gdevelop/json/GDObject.rkt"))

(define GDSpriteObject%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject")
    (field [f_animationList JR.null])))
(define (GDSpriteObject.jclassValue) GDSpriteObject%)
(JR.registerType "GDSpriteObject" GDSpriteObject%)

(JR.registerClass! GDSpriteObject% GDObject% #f)

(define (GDSpriteObject.jinit_2 this _type _jsonObject)
  (GDObject.jinit_2 this _type _jsonObject)
    (set-field! f_animationList this (BasicArrayListD.jnew_0))
    (let ([_projectStrings JR.null][_jsonArray JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (set! _projectStrings (GDProjectStrings.jm_getInstance_0))
        (set! _jsonArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_ANIMATIONS _projectStrings)))
        (set! _size (JR.valueCall _jsonArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (JR.get-field f_animationList this) jm_add_1 (GDAnimation.jnew_1 (JR.send _jsonArray jm_getJSONObject_1 _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (GDSpriteObject.jnew_2 _type _jsonObject)
  (JR.clinitChain GDObject%)
  (define this (new GDSpriteObject% [jclass "GDSpriteObject"]))
  (GDSpriteObject.jinit_2 this _type _jsonObject)
  this)



