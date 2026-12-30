#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.metadata

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GDParameterMetadata%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata")
    (field [f_type JR.null])
    (field [f_supplementaryInformation JR.null])
    (field [f_optional #f])
    (field [f_description JR.null])
    (field [f_codeOnly #f])
    (field [f_longDescription JR.null])
    (field [f_defaultValue JR.null])
    (field [f_name JR.null])
    (define/public (jm_setLongDescription_1 _longDescription)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_longDescription this _longDescription)
        (jreturn this))))
    (define/public (jm_setDefaultValue_1 _defaultValue)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_defaultValue this _defaultValue)
        (jreturn this))))))
(define (GDParameterMetadata.jclassValue) GDParameterMetadata%)
(JR.registerType "GDParameterMetadata" GDParameterMetadata%)

(define (GDParameterMetadata.jinit_5 this _type _supplementaryInformation _optional _description _codeOnly)
    
    
    
    
    
    (set-field! f_longDescription this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_defaultValue this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_name this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_type this _type)
        (JR.set-field! f_supplementaryInformation this _supplementaryInformation)
        (JR.set-field! f_optional this _optional)
        (JR.set-field! f_description this _description)
        (JR.set-field! f_codeOnly this _codeOnly))))
(define (GDParameterMetadata.jnew_5 _type _supplementaryInformation _optional _description _codeOnly)
  (define this (new GDParameterMetadata% [jclass "GDParameterMetadata"]))
  (GDParameterMetadata.jinit_5 this _type _supplementaryInformation _optional _description _codeOnly)
  this)



