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
(provide (all-defined-out))

(define GDPoint%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint")
    (field [f_logUtil JR.null])
    (field [f_name JR.null])
    (field [f_automatic #f])
    (field [f_x 0])
    (field [f_y 0])))
(define (GDPoint.jclassValue) GDPoint%)
(JR.registerType "GDPoint" GDPoint%)

(define (GDPoint.jinit_1 this _jsonObject)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    (let ([_projectStrings JR.null][_automatic JR.null])
      (let/ec jreturn
        (set! _projectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_name this (JR.send _jsonObject jm_getString_1 (JR.get-field f_NAME _projectStrings)))
        (set! _automatic #f)
        (when (JR.send _jsonObject jm_has_1 (JR.get-field f_AUTOMATIC _projectStrings))
            (begin
            (set! _automatic (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_AUTOMATIC _projectStrings)))))
        (JR.set-field! f_automatic this _automatic)
        (JR.set-field! f_x this (JR.send _jsonObject jm_getInt_1 (JR.get-field f_X _projectStrings)))
        (JR.set-field! f_y this (JR.send _jsonObject jm_getInt_1 (JR.get-field f_Y _projectStrings))))))
(define (GDPoint.jnew_1 _jsonObject)
  (define this (new GDPoint% [jclass "GDPoint"]))
  (GDPoint.jinit_1 this _jsonObject)
  this)



