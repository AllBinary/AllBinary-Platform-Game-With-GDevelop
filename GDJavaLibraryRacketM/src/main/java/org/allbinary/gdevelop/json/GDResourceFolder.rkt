#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define GDResourceFolder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDResourceFolder")
    (field [f_logUtil JR.null])
    (field [f_name JR.null])
    (field [f_resourceList JR.null])))
(define (GDResourceFolder.jclassValue) GDResourceFolder%)
(JR.registerType "GDResourceFolder" GDResourceFolder%)

(define GDResourceFolder.jcell_RESOURCES 'jnone)
(define (GDResourceFolder.jstatic_RESOURCES)
  (when (eq? GDResourceFolder.jcell_RESOURCES 'jnone) (set! GDResourceFolder.jcell_RESOURCES "Resources: "))
  GDResourceFolder.jcell_RESOURCES)
(define (GDResourceFolder.jsetstatic_RESOURCES value) (set! GDResourceFolder.jcell_RESOURCES value))

(define (GDResourceFolder.jinit_1 this _jsonObject)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (set-field! f_resourceList this (BasicArrayListD.jnew_0))
    (let ([_gdProjectStrings JR.null][_jsonArray JR.null][_size JR.null][_nextJSONObject JR.null][_index JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_name this (JR.send _jsonObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)))
        (set! _jsonArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_RESOURCES _gdProjectStrings)))
        (set! _size (JR.valueCall _jsonArray 'jm_length_0))
        (set! _nextJSONObject JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextJSONObject (JR.send _jsonArray jm_getJSONObject_1 _index))
            (JR.send (JR.get-field f_resourceList this) jm_add_1 (JR.send _nextJSONObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (GDResourceFolder.jstatic_RESOURCES) (JR.str (JR.send (JR.get-field f_resourceList this) jm_size_0))) this (JR.get-field f_CONSTRUCTOR _commonStrings)))))
(define (GDResourceFolder.jnew_1 _jsonObject)
  (define this (new GDResourceFolder% [jclass "GDResourceFolder"]))
  (GDResourceFolder.jinit_1 this _jsonObject)
  this)



