#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define GDCamera%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDCamera")
    (field [f_defaultSize #f])
    (field [f_defaultViewport #f])
    (field [f_x1 0.0])
    (field [f_y1 0.0])
    (field [f_x2 0.0])
    (field [f_y2 0.0])
    (field [f_width 0.0])
    (field [f_height 0.0])))
(define (GDCamera.jclassValue) GDCamera%)
(JR.registerType "GDCamera" GDCamera%)

(define (GDCamera.jinit_1 this _jsonObject)
    
    
    
    
    
    
    
    
    (let ([_gdProjectStrings JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_defaultSize this (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_DEFAULT_SIZE _gdProjectStrings)))
        (JR.set-field! f_defaultViewport this (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_DEFAULT_VIEWPORT _gdProjectStrings)))
        (JR.set-field! f_width this (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_WIDTH _gdProjectStrings)))
        (JR.set-field! f_height this (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_HEIGHT _gdProjectStrings)))
        (JR.set-field! f_x1 this (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_VIEWPORT_LEFT _gdProjectStrings)))
        (JR.set-field! f_y1 this (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_VIEWPORT_TOP _gdProjectStrings)))
        (JR.set-field! f_x2 this (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_VIEWPORT_RIGHT _gdProjectStrings)))
        (JR.set-field! f_y2 this (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_VIEWPORT_BOTTOM _gdProjectStrings))))))
(define (GDCamera.jnew_1 _jsonObject)
  (define this (new GDCamera% [jclass "GDCamera"]))
  (GDCamera.jinit_1 this _jsonObject)
  this)



