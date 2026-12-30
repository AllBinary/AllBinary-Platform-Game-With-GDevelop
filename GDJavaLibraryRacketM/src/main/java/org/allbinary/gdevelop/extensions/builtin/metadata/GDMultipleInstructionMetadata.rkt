#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.metadata

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDMultipleInstructionMetadata%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.metadata.GDMultipleInstructionMetadata")
    (field [f_expression JR.null])
    (field [f_conditionInstructionMetadata JR.null])
    (field [f_actionInstructionMetadata JR.null])
    (define/public (jm_addParameter_4 _type _label _optionalObjectType _parameterIsOptional)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_expression this) jm_addParameter_4 _type _label _optionalObjectType _parameterIsOptional)
        (JR.send (JR.get-field f_conditionInstructionMetadata this) jm_addParameter_4 _type _label _optionalObjectType _parameterIsOptional)
        (JR.send (JR.get-field f_actionInstructionMetadata this) jm_addParameter_4 _type _label _optionalObjectType _parameterIsOptional)
        (jreturn this))))
    (define/public (jm_useStandardParameters_1 _type)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_conditionInstructionMetadata this) jm_useStandardRelationalOperatorParameters_1 _type)
        (JR.send (JR.get-field f_actionInstructionMetadata this) jm_useStandardOperatorParameters_1 _type)
        (jreturn this))))))
(define (GDMultipleInstructionMetadata.jclassValue) GDMultipleInstructionMetadata%)
(JR.registerType "GDMultipleInstructionMetadata" GDMultipleInstructionMetadata%)

(define (GDMultipleInstructionMetadata.jinit_3 this _expression _conditionInstructionMetadata _actionInstructionMetadata)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_expression this _expression)
        (JR.set-field! f_conditionInstructionMetadata this _conditionInstructionMetadata)
        (JR.set-field! f_actionInstructionMetadata this _actionInstructionMetadata))))
(define (GDMultipleInstructionMetadata.jnew_3 _expression _conditionInstructionMetadata _actionInstructionMetadata)
  (define this (new GDMultipleInstructionMetadata% [jclass "GDMultipleInstructionMetadata"]))
  (GDMultipleInstructionMetadata.jinit_3 this _expression _conditionInstructionMetadata _actionInstructionMetadata)
  this)



