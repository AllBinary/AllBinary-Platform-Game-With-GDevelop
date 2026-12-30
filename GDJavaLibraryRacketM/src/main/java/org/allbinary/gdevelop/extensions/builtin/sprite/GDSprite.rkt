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
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDPoint.rkt" (GDPoint.jnew_1)])
(lazy-require ["./GDPolygon2d.rkt" (GDPolygon2d.jnew_1)])
(provide (all-defined-out))

(define GDSprite%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.sprite.GDSprite")
    (field [f_hasCustomCollisionMask #f])
    (field [f_imageAsString JR.null])
    (field [f_pointList JR.null])
    (field [f_originPoint JR.null])
    (field [f_centerPoint JR.null])
    (field [f_polygon2dList JR.null])))
(define (GDSprite.jclassValue) GDSprite%)
(JR.registerType "GDSprite" GDSprite%)

(define (GDSprite.jinit_1 this _jsonObject)
    
    
    (set-field! f_pointList this (BasicArrayListD.jnew_0))
    
    
    (set-field! f_polygon2dList this (BasicArrayListD.jnew_0))
    (let ([_projectStrings JR.null][_jsonArray JR.null][_size JR.null][_index JR.null][_polygon2dJSONArray JR.null][_size2 JR.null])
      (let/ec jreturn
        (set! _projectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_hasCustomCollisionMask this (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_HAS_CUSTOM_COLLISION_MASK _projectStrings)))
        (JR.set-field! f_imageAsString this (JR.send _jsonObject jm_getString_1 (JR.get-field f_IMAGE _projectStrings)))
        (set! _jsonArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_POINTS _projectStrings)))
        (set! _size (JR.valueCall _jsonArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (JR.get-field f_pointList this) jm_add_1 (GDPoint.jnew_1 (JR.send _jsonArray jm_getJSONObject_1 _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_originPoint this (GDPoint.jnew_1 (JR.send _jsonObject jm_getJSONObject_1 (JR.get-field f_ORIGIN_POINTS _projectStrings))))
        (JR.set-field! f_centerPoint this (GDPoint.jnew_1 (JR.send _jsonObject jm_getJSONObject_1 (JR.get-field f_CENTER_POINTS _projectStrings))))
        (set! _polygon2dJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_CUSTOM_COLLISION_MASK _projectStrings)))
        (set! _size2 (JR.valueCall _polygon2dJSONArray 'jm_length_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size2)
                (let/ec jcontinue
            (JR.send (JR.get-field f_polygon2dList this) jm_add_1 (GDPolygon2d.jnew_1 (JR.send _polygon2dJSONArray jm_getJSONArray_1 _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (GDSprite.jnew_1 _jsonObject)
  (define this (new GDSprite% [jclass "GDSprite"]))
  (GDSprite.jinit_1 this _jsonObject)
  this)



