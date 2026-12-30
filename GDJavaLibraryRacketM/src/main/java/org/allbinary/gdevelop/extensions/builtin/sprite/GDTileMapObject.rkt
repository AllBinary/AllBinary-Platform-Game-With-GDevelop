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
(lazy-require ["./GDContent.rkt" (GDContent.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/gdevelop/json/GDObject.rkt"))

(define GDTileMapObject%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject")
    (field [f_content JR.null])))
(define (GDTileMapObject.jclassValue) GDTileMapObject%)
(JR.registerType "GDTileMapObject" GDTileMapObject%)

(JR.registerClass! GDTileMapObject% GDObject% #f)

(define (GDTileMapObject.jinit_2 this _type _jsonObject)
  (GDObject.jinit_2 this _type _jsonObject)
    
    (let ([_projectStrings JR.null][_contentJSONObject JR.null])
      (let/ec jreturn
        (void)
        (set! _projectStrings (GDProjectStrings.jm_getInstance_0))
        (set! _contentJSONObject (JR.send _jsonObject jm_getJSONObject_1 (JR.get-field f_CONTENT _projectStrings)))
        (JR.set-field! f_content this (GDContent.jnew_1 _contentJSONObject)))))
(define (GDTileMapObject.jnew_2 _type _jsonObject)
  (JR.clinitChain GDObject%)
  (define this (new GDTileMapObject% [jclass "GDTileMapObject"]))
  (GDTileMapObject.jinit_2 this _type _jsonObject)
  this)



