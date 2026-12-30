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
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define GDPolygon2d%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.sprite.GDPolygon2d")
    (field [f_pointList JR.null])))
(define (GDPolygon2d.jclassValue) GDPolygon2d%)
(JR.registerType "GDPolygon2d" GDPolygon2d%)

(define (GDPolygon2d.jinit_1 this _jsonArray)
    (set-field! f_pointList this (BasicArrayListD.jnew_0))
    (let ([_pointFactory JR.null][_projectStrings JR.null][_size JR.null][_jsonObject JR.null][_index JR.null])
      (let/ec jreturn
        (set! _pointFactory (PointFactory.jm_getInstance_0))
        (set! _projectStrings (GDProjectStrings.jm_getInstance_0))
        (set! _size (JR.valueCall _jsonArray 'jm_length_0))
        (set! _jsonObject JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _jsonObject (JR.send _jsonArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_pointList this) jm_add_1 (JR.send _pointFactory jm_createXY_2 (JR.send _jsonObject jm_getInt_1 (JR.get-field f_X _projectStrings)) (JR.send _jsonObject jm_getInt_1 (JR.get-field f_Y _projectStrings)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (GDPolygon2d.jnew_1 _jsonArray)
  (define this (new GDPolygon2d% [jclass "GDPolygon2d"]))
  (GDPolygon2d.jinit_1 this _jsonArray)
  this)



