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
(lazy-require ["../../../../../../org/allbinary/gdevelop/extensions/GDPlatformExtension.rkt" (GDPlatformExtension.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/ABHashMap.rkt" (ABHashMap.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDParameterFactory.rkt" (GDParameterFactory.jm_getInstance_0)])
(lazy-require ["./GDInstructionMetadata.rkt" (GDInstructionMetadata.jnew_8)])
(lazy-require ["./GDExpressionMetadata.rkt" (GDExpressionMetadata.jnew_7)])
(lazy-require ["./GDMultipleInstructionMetadata.rkt" (GDMultipleInstructionMetadata.jnew_3)])
(provide (all-defined-out))

(define GDBehaviorMetadata%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata")
    (field [f_commonSeps JR.null])
    (field [f_parameterFactory JR.null])
    (field [f_extensionNamespace JR.null])
    (field [f_aname JR.null])
    (field [f_fullname JR.null])
    (field [f_defaultName JR.null])
    (field [f_description JR.null])
    (field [f_group JR.null])
    (field [f_icon24x24 JR.null])
    (field [f_className JR.null])
    (field [f_behavior JR.null])
    (field [f_behaviorsSharedData JR.null])
    (field [f_conditionInstructionMetadataList JR.null])
    (field [f_actionInstructionMetadataList JR.null])
    (field [f_nameToConditionInstructionMetadataMap JR.null])
    (field [f_nameToActionInstructionMetadataMap JR.null])
    (field [f_nameToExpressionMetadataMap JR.null])
    (field [f_nameToStrExpressionMetadataMap JR.null])
    (define/public (jm_addCondition_7 _name _fullname _description _sentence _group _icon _smallicon)
    (let ([_nameWithNamespace JR.null][_instructionMetadata JR.null])
      (let/ec jreturn
        (set! _nameWithNamespace (if (= (string-length (JR.get-field f_extensionNamespace this)) 0) _name (JR.concat (JR.get-field f_extensionNamespace this) _name)))
        (set! _instructionMetadata (GDInstructionMetadata.jnew_8 (JR.get-field f_extensionNamespace this) _nameWithNamespace _fullname _description _sentence _group _icon _smallicon))
        (JR.send (JR.get-field f_conditionInstructionMetadataList this) jm_add_1 _instructionMetadata)
        (jreturn _instructionMetadata))))
    (define/public (jm_addAction_7 _name _fullname _description _sentence _group _icon _smallicon)
    (let ([_nameWithNamespace JR.null][_instructionMetadata JR.null])
      (let/ec jreturn
        (set! _nameWithNamespace (if (= (string-length (JR.get-field f_extensionNamespace this)) 0) _name (JR.concat (JR.get-field f_extensionNamespace this) _name)))
        (set! _instructionMetadata (GDInstructionMetadata.jnew_8 (JR.get-field f_extensionNamespace this) _nameWithNamespace _fullname _description _sentence _group _icon _smallicon))
        (JR.send (JR.get-field f_actionInstructionMetadataList this) jm_add_1 _instructionMetadata)
        (jreturn _instructionMetadata))))
    (define/public (jm_addScopedCondition_7 _name _fullname _description _sentence _group _icon _smallicon)
    (let ([_nameWithNamespace JR.null][_instructionMetadata JR.null])
      (let/ec jreturn
        (set! _nameWithNamespace (JR.toString (JR.send (JR.send (JR.send (StringBuilder.jnew_0) jm_append_1 (JR.send this jm_getName_0)) jm_append_1 (JR.get-field f_NAMESPACE_SEP (GDPlatformExtension.jm_getInstance_0))) jm_append_1 _name)))
        (set! _instructionMetadata (GDInstructionMetadata.jnew_8 (JR.get-field f_extensionNamespace this) _nameWithNamespace _fullname _description _sentence _group _icon _smallicon))
        (JR.send (JR.get-field f_nameToConditionInstructionMetadataMap this) jm_put_2 _nameWithNamespace _instructionMetadata)
        (jreturn _instructionMetadata))))
    (define/public (jm_addScopedAction_7 _name _fullname _description _sentence _group _icon _smallicon)
    (let ([_nameWithNamespace JR.null][_instructionMetadata JR.null])
      (let/ec jreturn
        (set! _nameWithNamespace (JR.toString (JR.send (JR.send (JR.send (StringBuilder.jnew_0) jm_append_1 (JR.send this jm_getName_0)) jm_append_1 (JR.get-field f_NAMESPACE_SEP (GDPlatformExtension.jm_getInstance_0))) jm_append_1 _name)))
        (set! _instructionMetadata (GDInstructionMetadata.jnew_8 (JR.get-field f_extensionNamespace this) _nameWithNamespace _fullname _description _sentence _group _icon _smallicon))
        (JR.send (JR.get-field f_nameToActionInstructionMetadataMap this) jm_put_2 _nameWithNamespace _instructionMetadata)
        (jreturn _instructionMetadata))))
    (define/public (jm_addExpression_5 _name _fullname _description _group _smallicon)
    (let ([_expressionMetadata JR.null])
      (let/ec jreturn
        (set! _expressionMetadata (GDExpressionMetadata.jnew_7 (JR.get-field f_NUMBER (JR.get-field f_parameterFactory this)) (JR.get-field f_extensionNamespace this) _name _fullname _description _group _smallicon))
        (JR.send (JR.get-field f_nameToExpressionMetadataMap this) jm_put_2 _name _expressionMetadata)
        (jreturn _expressionMetadata))))
    (define/public (jm_addStrExpression_5 _name _fullname _description _group _smallicon)
    (let ([_expressionMetadata JR.null])
      (let/ec jreturn
        (set! _expressionMetadata (GDExpressionMetadata.jnew_7 (JR.get-field f_STRING (JR.get-field f_parameterFactory this)) (JR.get-field f_extensionNamespace this) _name _fullname _description _group _smallicon))
        (JR.send (JR.get-field f_nameToStrExpressionMetadataMap this) jm_put_2 _name _expressionMetadata)
        (jreturn _expressionMetadata))))
    (define/public (jm_addExpressionAndConditionAndAction_7 _type _name _fullname _descriptionSubject _sentenceName _group _icon)
    (let ([_expression JR.null][_conditionInstructionMetadata JR.null][_actionInstructionMetadata JR.null])
      (let/ec jreturn
        (set! _expression (if (eq? _type (JR.get-field f_NUMBER (JR.get-field f_parameterFactory this))) (JR.send this jm_addExpression_5 _name _fullname (JR.toString (JR.send (JR.send (JR.send (StringBuilder.jnew_0) jm_append_1 (GDBehaviorMetadata.jstatic_RETURN_)) jm_append_1 _descriptionSubject) jm_append_1 (JR.get-field f_PERIOD (JR.get-field f_commonSeps this)))) _group _icon) (JR.send this jm_addStrExpression_5 _name _fullname (JR.toString (JR.send (JR.send (JR.send (StringBuilder.jnew_0) jm_append_1 (GDBehaviorMetadata.jstatic_RETURN_)) jm_append_1 _descriptionSubject) jm_append_1 (JR.get-field f_PERIOD (JR.get-field f_commonSeps this)))) _group _icon)))
        (set! _conditionInstructionMetadata (JR.send this jm_addScopedCondition_7 _name _fullname (JR.toString (JR.send (JR.send (JR.send (StringBuilder.jnew_0) jm_append_1 (GDBehaviorMetadata.jstatic_COMPARE_)) jm_append_1 _descriptionSubject) jm_append_1 (JR.get-field f_PERIOD (JR.get-field f_commonSeps this)))) _sentenceName _group _icon _icon))
        (set! _actionInstructionMetadata (JR.send this jm_addScopedAction_7 (JR.concat "Set" _name) _fullname (JR.toString (JR.send (JR.send (JR.send (StringBuilder.jnew_0) jm_append_1 (GDBehaviorMetadata.jstatic_COMPARE_)) jm_append_1 _descriptionSubject) jm_append_1 (JR.get-field f_PERIOD (JR.get-field f_commonSeps this)))) _sentenceName _group _icon _icon))
        (jreturn (GDMultipleInstructionMetadata.jnew_3 _expression _conditionInstructionMetadata _actionInstructionMetadata)))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_type (JR.get-field f_behavior this))))))))
(define (GDBehaviorMetadata.jclassValue) GDBehaviorMetadata%)
(JR.registerType "GDBehaviorMetadata" GDBehaviorMetadata%)

(define GDBehaviorMetadata.jcell_RETURN_ 'jnone)
(define (GDBehaviorMetadata.jstatic_RETURN_)
  (when (eq? GDBehaviorMetadata.jcell_RETURN_ 'jnone) (set! GDBehaviorMetadata.jcell_RETURN_ "Return "))
  GDBehaviorMetadata.jcell_RETURN_)
(define (GDBehaviorMetadata.jsetstatic_RETURN_ value) (set! GDBehaviorMetadata.jcell_RETURN_ value))

(define GDBehaviorMetadata.jcell_COMPARE_ 'jnone)
(define (GDBehaviorMetadata.jstatic_COMPARE_)
  (when (eq? GDBehaviorMetadata.jcell_COMPARE_ 'jnone) (set! GDBehaviorMetadata.jcell_COMPARE_ "Compare "))
  GDBehaviorMetadata.jcell_COMPARE_)
(define (GDBehaviorMetadata.jsetstatic_COMPARE_ value) (set! GDBehaviorMetadata.jcell_COMPARE_ value))

(define (GDBehaviorMetadata.jinit_10 this _extensionNamespace _name _fullname _defaultName _description _group _icon24x24 _className _behavior _behaviorsSharedData)
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_parameterFactory this (GDParameterFactory.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    (set-field! f_conditionInstructionMetadataList this (BasicArrayListD.jnew_0))
    (set-field! f_actionInstructionMetadataList this (BasicArrayListD.jnew_0))
    (set-field! f_nameToConditionInstructionMetadataMap this (ABHashMap.jnew_0))
    (set-field! f_nameToActionInstructionMetadataMap this (ABHashMap.jnew_0))
    (set-field! f_nameToExpressionMetadataMap this (ABHashMap.jnew_0))
    (set-field! f_nameToStrExpressionMetadataMap this (ABHashMap.jnew_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_extensionNamespace this _extensionNamespace)
        (JR.set-field! f_aname this _name)
        (JR.set-field! f_fullname this _fullname)
        (JR.set-field! f_defaultName this _defaultName)
        (JR.set-field! f_description this _description)
        (JR.set-field! f_group this _group)
        (JR.set-field! f_icon24x24 this _icon24x24)
        (JR.set-field! f_className this _className)
        (JR.set-field! f_behavior this _behavior)
        (JR.set-field! f_behaviorsSharedData this _behaviorsSharedData))))
(define (GDBehaviorMetadata.jnew_10 _extensionNamespace _name _fullname _defaultName _description _group _icon24x24 _className _behavior _behaviorsSharedData)
  (define this (new GDBehaviorMetadata% [jclass "GDBehaviorMetadata"]))
  (GDBehaviorMetadata.jinit_10 this _extensionNamespace _name _fullname _defaultName _description _group _icon24x24 _className _behavior _behaviorsSharedData)
  this)



