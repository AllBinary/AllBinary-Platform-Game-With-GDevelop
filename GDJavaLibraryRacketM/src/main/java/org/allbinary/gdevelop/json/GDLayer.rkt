#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define GDLayer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDLayer")
    (field [f_name JR.null])
    (field [f_isVisible #f])
    (field [f_isLightingLayer #f])
    (field [f_followBaseLayerCamera #f])
    (field [f_ambientLightBasicColor JR.null])
    (field [f_cameraList JR.null])
    (field [f_effectsList JR.null])))
(define (GDLayer.jclassValue) GDLayer%)
(JR.registerType "GDLayer" GDLayer%)

(define (GDLayer.jinit_1 this _jsonObject)
    
    
    
    
    
    (set-field! f_cameraList this (BasicArrayListD.jnew_0))
    (set-field! f_effectsList this (BasicArrayListD.jnew_0))
    (let ([_gdProjectStrings JR.null][_name JR.null][_isVisible JR.null][_isLightingLayer JR.null][_followBaseLayerCamera JR.null][_ambientLightBasicColor JR.null][_camerasJSONArray JR.null][_size JR.null][_nextJSONObject JR.null][_index JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (set! _name JR.null)
        (if (JR.send _jsonObject jm_has_1 (JR.get-field f_NAME _gdProjectStrings))
            (begin
            (set! _name (JR.send _jsonObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings))))
            (begin
            (set! _name (Integer.jm_toHexString_1 (JR.send this jm_hashCode_0)))))
        (JR.set-field! f_name this _name)
        (set! _isVisible #f)
        (if (JR.send _jsonObject jm_has_1 (JR.get-field f_VISIBILITY _gdProjectStrings))
            (begin
            (set! _isVisible (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_VISIBILITY _gdProjectStrings))))
            (begin
            (set! _isVisible #f)))
        (JR.set-field! f_isVisible this _isVisible)
        (set! _isLightingLayer #f)
        (if (JR.send _jsonObject jm_has_1 (JR.get-field f_IS_LIGHTING_LAYER _gdProjectStrings))
            (begin
            (set! _isLightingLayer (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_IS_LIGHTING_LAYER _gdProjectStrings))))
            (begin
            (set! _isLightingLayer #f)))
        (JR.set-field! f_isLightingLayer this _isLightingLayer)
        (set! _followBaseLayerCamera #f)
        (if (JR.send _jsonObject jm_has_1 (JR.get-field f_FOLLOW_BASE_LAYER_CAMERA _gdProjectStrings))
            (begin
            (set! _followBaseLayerCamera (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_FOLLOW_BASE_LAYER_CAMERA _gdProjectStrings))))
            (begin
            (set! _followBaseLayerCamera #f)))
        (JR.set-field! f_followBaseLayerCamera this _followBaseLayerCamera)
        (set! _ambientLightBasicColor JR.null)
        (if (JR.send _jsonObject jm_has_1 (JR.get-field f_AMBIENT_LIGHT_COLOR_R _gdProjectStrings))
            (begin
            (set! _ambientLightBasicColor (JR.send (BasicColorFactory.jm_getInstance_0) jm_createInstanceARGB_5 (JR.get-field f_ALPHA (BasicColorUtil.jm_getInstance_0)) (JR.send _jsonObject jm_getInt_1 (JR.get-field f_AMBIENT_LIGHT_COLOR_R _gdProjectStrings)) (JR.send _jsonObject jm_getInt_1 (JR.get-field f_AMBIENT_LIGHT_COLOR_G _gdProjectStrings)) (JR.send _jsonObject jm_getInt_1 (JR.get-field f_AMBIENT_LIGHT_COLOR_B _gdProjectStrings)) (JR.get-field f_name this))))
            (begin
            (set! _ambientLightBasicColor (JR.get-field f_BLACK (BasicColorFactory.jm_getInstance_0)))))
        (JR.set-field! f_ambientLightBasicColor this _ambientLightBasicColor)
        (when (JR.send _jsonObject jm_has_1 (JR.get-field f_CAMERAS _gdProjectStrings))
            (begin
            (set! _camerasJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_CAMERAS _gdProjectStrings)))
            (set! _size (JR.valueCall _camerasJSONArray 'jm_length_0))
            (set! _nextJSONObject JR.null)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _nextJSONObject (JR.send _camerasJSONArray jm_getJSONObject_1 _index))
                (JR.send (JR.get-field f_cameraList this) jm_add_1 (GDLayer.jnew_1 _nextJSONObject)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (GDLayer.jnew_1 _jsonObject)
  (define this (new GDLayer% [jclass "GDLayer"]))
  (GDLayer.jinit_1 this _jsonObject)
  this)



