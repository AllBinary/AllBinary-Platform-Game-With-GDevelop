#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.sprite

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDSprite.rkt" (GDSprite.jnew_1)])
(provide (all-defined-out))

(define GDDirection%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.sprite.GDDirection")
    (field [f_logUtil JR.null])
    (field [f_looping #f])
    (field [f_timeBetweenFrames 0])
    (field [f_spriteList JR.null])))
(define (GDDirection.jclassValue) GDDirection%)
(JR.registerType "GDDirection" GDDirection%)

(define (GDDirection.jinit_1 this _jsonObject)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (set-field! f_spriteList this (BasicArrayListD.jnew_0))
    (let ([_projectStrings JR.null][_jsonArray JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _projectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_looping this (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_LOOPING _projectStrings)))
        (JR.set-field! f_timeBetweenFrames this (JR.send _jsonObject jm_getInt_1 (JR.get-field f_TIME_BETWEEN_FRAMES _projectStrings)))
        (set! _jsonArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_SPRITES _projectStrings)))
        (set! _size (JR.valueCall _jsonArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (JR.get-field f_spriteList this) jm_add_1 (GDSprite.jnew_1 (JR.send _jsonArray jm_getJSONObject_1 _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (GDDirection.jnew_1 _jsonObject)
  (define this (new GDDirection% [jclass "GDDirection"]))
  (GDDirection.jinit_1 this _jsonObject)
  this)



