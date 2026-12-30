#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.metadata

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/StringBuilder.rkt")
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDParameterFactory.rkt" (GDParameterFactory.jm_getInstance_0)])
(lazy-require ["./GDExtraInformation.rkt" (GDExtraInformation.jnew_0)])
(lazy-require ["./GDParameterMetadata.rkt" (GDParameterMetadata.jnew_5)])
(provide (all-defined-out))

(define GDInstructionMetadata%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata")
    (field [f_parameterFactory JR.null])
    (field [f_commonSeps JR.null])
    (field [f_stringUtil JR.null])
    (field [f_name JR.null])
    (field [f_fullname JR.null])
    (field [f_description JR.null])
    (field [f_sentence JR.null])
    (field [f_group JR.null])
    (field [f_icon JR.null])
    (field [f_smallIcon JR.null])
    (field [f_extensionNamespace JR.null])
    (field [f_helpPath JR.null])
    (field [f_canHaveSubInstructions #f])
    (field [f_isPrivate #f])
    (field [f_objectInstruction #f])
    (field [f_behaviorInstruction #f])
    (field [f_codeExtraInformation JR.null])
    (field [f_parameterList JR.null])
    (field [f_hidden #f])
    (field [f_usageComplexity 0])
    (define/public (jm_addParameter_4 _type _description _optionalObjectType _parameterIsOptional)
    (let ([_supplementaryInformation JR.null][_parameterMetadata JR.null])
      (let/ec jreturn
        (set! _supplementaryInformation (if (or (JR.send (JR.get-field f_parameterFactory this) jm_isObject_1 _type) (JR.send (JR.get-field f_parameterFactory this) jm_isBehavior_1 _type)) (if (= (string-length _optionalObjectType) 0) (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)) (JR.concat (JR.get-field f_extensionNamespace this) _optionalObjectType)) _optionalObjectType))
        (set! _parameterMetadata (GDParameterMetadata.jnew_5 _type _supplementaryInformation _parameterIsOptional _description #f))
        (JR.send (JR.get-field f_parameterList this) jm_add_1 _parameterMetadata)
        (jreturn this))))
    (define/public (jm_addCodeOnlyParameter_2 _type _supplementaryInformation)
    (let ([_parameterMetadata JR.null])
      (let/ec jreturn
        (set! _parameterMetadata (GDParameterMetadata.jnew_5 _type _supplementaryInformation #f (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)) #f))
        (JR.send (JR.get-field f_parameterList this) jm_add_1 _parameterMetadata)
        (jreturn this))))
    (define/public (jm_useStandardRelationalOperatorParameters_1 _type)
    (let ([_operatorParamIndex JR.null][_valueParamIndex JR.null][_stringBuilder JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_codeExtraInformation this) jm_setManipulatedType_1 _type)
        (JR.send this jm_addParameter_4 (JR.get-field f_RELATIONAL_OPERATOR (JR.get-field f_parameterFactory this)) "Sign of the test" (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)) #f)
        (JR.send this jm_addParameter_4 (if (eq? _type (JR.get-field f_NUMBER (JR.get-field f_parameterFactory this))) (JR.get-field f_EXPRESSION (JR.get-field f_parameterFactory this)) _type) "Value to compare" (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)) #f)
        (set! _operatorParamIndex (JR.i32 (- (JR.send (JR.get-field f_parameterList this) jm_size_0) 2)))
        (set! _valueParamIndex (JR.i32 (- (JR.send (JR.get-field f_parameterList this) jm_size_0) 1)))
        (if (or (JR.get-field f_objectInstruction this) (JR.get-field f_behaviorInstruction this))
            (begin
            (set! _stringBuilder (StringBuilder.jnew_0))
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_sentence this))
            (JR.send _stringBuilder jm_append_1 (GDInstructionMetadata.jstatic__OF_PARAM0_))
            (JR.send _stringBuilder jm_append_1 (GDInstructionMetadata.jstatic__PARAM))
            (JR.send _stringBuilder jm_append_1 _operatorParamIndex)
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this)))
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
            (JR.send _stringBuilder jm_append_1 (GDInstructionMetadata.jstatic__PARAM))
            (JR.send _stringBuilder jm_append_1 _valueParamIndex)
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this)))
            (JR.set-field! f_sentence this (JR.send _stringBuilder jm_toString_0)))
            (begin
            (set! _stringBuilder (StringBuilder.jnew_0))
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_sentence this))
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
            (JR.send _stringBuilder jm_append_1 (GDInstructionMetadata.jstatic__PARAM))
            (JR.send _stringBuilder jm_append_1 _operatorParamIndex)
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this)))
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
            (JR.send _stringBuilder jm_append_1 (GDInstructionMetadata.jstatic__PARAM))
            (JR.send _stringBuilder jm_append_1 _valueParamIndex)
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this)))
            (JR.set-field! f_sentence this (JR.send _stringBuilder jm_toString_0))))
        (jreturn this))))
    (define/public (jm_setParameterLongDescription_1 _longDescription)
    (let ([_gdParameterMetadata JR.null])
      (let/ec jreturn
        (when (> (JR.send (JR.get-field f_parameterList this) jm_size_0) 0)
            (begin
            (set! _gdParameterMetadata (JR.send (JR.get-field f_parameterList this) jm_get_1 (JR.i32 (- (JR.send (JR.get-field f_parameterList this) jm_size_0) 1))))
            (JR.send _gdParameterMetadata jm_setLongDescription_1 _longDescription)))
        (jreturn this))))
    (define/public (jm_setDefaultValue_1 _defaultValue)
    (let ([_gdParameterMetadata JR.null])
      (let/ec jreturn
        (when (> (JR.send (JR.get-field f_parameterList this) jm_size_0) 0)
            (begin
            (set! _gdParameterMetadata (JR.send (JR.get-field f_parameterList this) jm_get_1 (JR.i32 (- (JR.send (JR.get-field f_parameterList this) jm_size_0) 1))))
            (JR.send _gdParameterMetadata jm_setDefaultValue_1 _defaultValue)))
        (jreturn this))))
    (define/public (jm_setHidden_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hidden this #t)
        (jreturn this))))
    (define/public (jm_useStandardOperatorParameters_1 _type)
    (let ([_operatorParamIndex JR.null][_valueParamIndex JR.null][_stringBuilder JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_codeExtraInformation this) jm_setManipulatedType_1 _type)
        (JR.send this jm_addParameter_4 (JR.get-field f_OPERATOR (JR.get-field f_parameterFactory this)) "Modification's sign" (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)) #f)
        (JR.send this jm_addParameter_4 (if (eq? _type (JR.get-field f_NUMBER (JR.get-field f_parameterFactory this))) (JR.get-field f_EXPRESSION (JR.get-field f_parameterFactory this)) _type) "Value" (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)) #f)
        (set! _operatorParamIndex (JR.i32 (- (JR.send (JR.get-field f_parameterList this) jm_size_0) 2)))
        (set! _valueParamIndex (JR.i32 (- (JR.send (JR.get-field f_parameterList this) jm_size_0) 1)))
        (if (or (JR.get-field f_objectInstruction this) (JR.get-field f_behaviorInstruction this))
            (begin
            (set! _stringBuilder (StringBuilder.jnew_0))
            (JR.send _stringBuilder jm_append_1 "Change ")
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_sentence this))
            (JR.send _stringBuilder jm_append_1 " of _PARAM0_: ")
            (JR.send _stringBuilder jm_append_1 (GDInstructionMetadata.jstatic__PARAM))
            (JR.send _stringBuilder jm_append_1 _operatorParamIndex)
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this)))
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
            (JR.send _stringBuilder jm_append_1 (GDInstructionMetadata.jstatic__PARAM))
            (JR.send _stringBuilder jm_append_1 _valueParamIndex)
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this)))
            (JR.set-field! f_sentence this (JR.send _stringBuilder jm_toString_0)))
            (begin
            (set! _stringBuilder (StringBuilder.jnew_0))
            (JR.send _stringBuilder jm_append_1 "Change ")
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_sentence this))
            (JR.send _stringBuilder jm_append_1 ": ")
            (JR.send _stringBuilder jm_append_1 (GDInstructionMetadata.jstatic__PARAM))
            (JR.send _stringBuilder jm_append_1 _operatorParamIndex)
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this)))
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
            (JR.send _stringBuilder jm_append_1 (GDInstructionMetadata.jstatic__PARAM))
            (JR.send _stringBuilder jm_append_1 _valueParamIndex)
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this)))
            (JR.set-field! f_sentence this (JR.send _stringBuilder jm_toString_0))))
        (jreturn this))))
    (define/public (jm_markAsSimple_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_usageComplexity this 2)
        (jreturn this))))
    (define/public (jm_markAsAdvanced_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_usageComplexity this 7)
        (jreturn this))))
    (define/public (jm_markAsComplex_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_usageComplexity this 9)
        (jreturn this))))))
(define (GDInstructionMetadata.jclassValue) GDInstructionMetadata%)
(JR.registerType "GDInstructionMetadata" GDInstructionMetadata%)

(define GDInstructionMetadata.jcell__PARAM 'jnone)
(define (GDInstructionMetadata.jstatic__PARAM)
  (when (eq? GDInstructionMetadata.jcell__PARAM 'jnone) (set! GDInstructionMetadata.jcell__PARAM "_PARAM"))
  GDInstructionMetadata.jcell__PARAM)
(define (GDInstructionMetadata.jsetstatic__PARAM value) (set! GDInstructionMetadata.jcell__PARAM value))

(define GDInstructionMetadata.jcell__OF_PARAM0_ 'jnone)
(define (GDInstructionMetadata.jstatic__OF_PARAM0_)
  (when (eq? GDInstructionMetadata.jcell__OF_PARAM0_ 'jnone) (set! GDInstructionMetadata.jcell__OF_PARAM0_ " of _PARAM0_ "))
  GDInstructionMetadata.jcell__OF_PARAM0_)
(define (GDInstructionMetadata.jsetstatic__OF_PARAM0_ value) (set! GDInstructionMetadata.jcell__OF_PARAM0_ value))

(define (GDInstructionMetadata.jinit_8 this _extensionNamespace _name _fullname _description _sentence _group _icon _smallIcon)
    (set-field! f_parameterFactory this (GDParameterFactory.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_codeExtraInformation this (GDExtraInformation.jnew_0))
    (set-field! f_parameterList this (BasicArrayListD.jnew_0))
    
    (set-field! f_usageComplexity this 5)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_extensionNamespace this _extensionNamespace)
        (JR.set-field! f_name this _name)
        (JR.set-field! f_fullname this _fullname)
        (JR.set-field! f_description this _description)
        (JR.set-field! f_sentence this _sentence)
        (JR.set-field! f_group this _group)
        (JR.set-field! f_icon this _icon)
        (JR.set-field! f_smallIcon this _smallIcon)
        (JR.set-field! f_helpPath this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
        (JR.set-field! f_canHaveSubInstructions this #f)
        (JR.set-field! f_hidden this #f)
        (JR.set-field! f_isPrivate this #f)
        (JR.set-field! f_objectInstruction this #f)
        (JR.set-field! f_behaviorInstruction this #f))))
(define (GDInstructionMetadata.jnew_8 _extensionNamespace _name _fullname _description _sentence _group _icon _smallIcon)
  (define this (new GDInstructionMetadata% [jclass "GDInstructionMetadata"]))
  (GDInstructionMetadata.jinit_8 this _extensionNamespace _name _fullname _description _sentence _group _icon _smallIcon)
  this)



