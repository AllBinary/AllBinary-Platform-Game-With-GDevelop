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
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDParameterFactory.rkt" (GDParameterFactory.jm_getInstance_0)])
(lazy-require ["./GDParameterMetadata.rkt" (GDParameterMetadata.jnew_5)])
(provide (all-defined-out))

(define GDExpressionMetadata%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata")
    (field [f_stringUtil JR.null])
    (field [f_parameterFactory JR.null])
    (field [f_returnType JR.null])
    (field [f_fullname JR.null])
    (field [f_description JR.null])
    (field [f_group JR.null])
    (field [f_smallIconFilename JR.null])
    (field [f_extensionNamespace JR.null])
    (field [f_isPrivate #f])
    (field [f_parameterMetadataList JR.null])
    (field [f_shown #f])
    (field [f_helpPath JR.null])
    (define/public (jm_addParameter_4 _type _description _optionalObjectType _parameterIsOptional)
    (let ([_supplementaryInformation JR.null][_parameterMetadata JR.null])
      (let/ec jreturn
        (set! _supplementaryInformation (if (or (JR.send (JR.get-field f_parameterFactory this) jm_isObject_1 _type) (JR.send (JR.get-field f_parameterFactory this) jm_isBehavior_1 _type)) (if (= (string-length _optionalObjectType) 0) (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)) (JR.concat (JR.get-field f_extensionNamespace this) _optionalObjectType)) _optionalObjectType))
        (set! _parameterMetadata (GDParameterMetadata.jnew_5 _type _supplementaryInformation _parameterIsOptional _description #f))
        (JR.send (JR.get-field f_parameterMetadataList this) jm_add_1 _parameterMetadata)
        (jreturn this))))
    (define/public (jm_addCodeOnlyParameter_2 _type _supplementaryInformation)
    (let ([_parameterMetadata JR.null])
      (let/ec jreturn
        (set! _parameterMetadata (GDParameterMetadata.jnew_5 _type _supplementaryInformation #f (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)) #t))
        (JR.send (JR.get-field f_parameterMetadataList this) jm_add_1 _parameterMetadata)
        (jreturn this))))
    (define/public (jm_setHidden_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_shown this #f)
        (jreturn this))))))
(define (GDExpressionMetadata.jclassValue) GDExpressionMetadata%)
(JR.registerType "GDExpressionMetadata" GDExpressionMetadata%)

(define (GDExpressionMetadata.jinit_7 this _returnType _extensionNamespace _name _fullname _description _group _smallicon)
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_parameterFactory this (GDParameterFactory.jm_getInstance_0))
    
    
    
    
    
    
    
    (set-field! f_parameterMetadataList this (BasicArrayListD.jnew_0))
    
    (set-field! f_helpPath this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_returnType this _returnType)
        (JR.set-field! f_extensionNamespace this _extensionNamespace)
        (JR.set-field! f_fullname this _fullname)
        (JR.set-field! f_description this _description)
        (JR.set-field! f_group this _group)
        (JR.set-field! f_shown this #t)
        (JR.set-field! f_smallIconFilename this _smallicon)
        (JR.set-field! f_isPrivate this #f))))
(define (GDExpressionMetadata.jnew_7 _returnType _extensionNamespace _name _fullname _description _group _smallicon)
  (define this (new GDExpressionMetadata% [jclass "GDExpressionMetadata"]))
  (GDExpressionMetadata.jinit_7 this _returnType _extensionNamespace _name _fullname _description _group _smallicon)
  this)



