#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/gdevelop/json/GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GDResource%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.resource.GDResource")
    (field [f_kind JR.null])
    (field [f_name JR.null])
    (field [f_metadata JR.null])
    (field [f_originName JR.null])
    (field [f_originIdentifier JR.null])
    (field [f_userAdded #f])
    (field [f_fileAsString JR.null])))
(define (GDResource.jclassValue) GDResource%)
(JR.registerType "GDResource" GDResource%)

(define (GDResource.jinit_2 this _kind _jsonObject)
    
    
    
    
    
    
    
    (let ([_gdProjectStrings JR.null][_originJSONObject JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_kind this _kind)
        (JR.set-field! f_name this (JR.send _jsonObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)))
        (JR.set-field! f_metadata this (JR.send _jsonObject jm_getString_1 (JR.get-field f_METADATA _gdProjectStrings)))
        (JR.set-field! f_userAdded this (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_USER_ADDED _gdProjectStrings)))
        (if (JR.send _jsonObject jm_has_1 (JR.get-field f_ORIGIN _gdProjectStrings))
            (begin
            (set! _originJSONObject (JR.send _jsonObject jm_getJSONObject_1 (JR.get-field f_ORIGIN _gdProjectStrings)))
            (JR.set-field! f_originName this (JR.send _originJSONObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)))
            (JR.set-field! f_originIdentifier this (JR.send _originJSONObject jm_getString_1 (JR.get-field f_IDENTIFIER _gdProjectStrings))))
            (begin
            (JR.set-field! f_originName this (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))
            (JR.set-field! f_originIdentifier this (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))))
        (JR.set-field! f_fileAsString this (JR.send _jsonObject jm_getString_1 (JR.get-field f_FILE _gdProjectStrings))))))
(define (GDResource.jnew_2 _kind _jsonObject)
  (define this (new GDResource% [jclass "GDResource"]))
  (GDResource.jinit_2 this _kind _jsonObject)
  this)



