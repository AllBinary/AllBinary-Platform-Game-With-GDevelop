# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GDMultipleInstructionMetadata
(var jproto nil)
(var jnew_3 nil)
(var jm_addParameter nil)
(var jm_useStandardParameters nil)

    
(set jnew_3 (fn jnew_3 [_expression _conditionInstructionMetadata _actionInstructionMetadata]
    (var this (JR/constructorTable @{:jclass "GDMultipleInstructionMetadata" :jname "org.allbinary.gdevelop.extensions.builtin.metadata.GDMultipleInstructionMetadata" :f_expression nil :f_conditionInstructionMetadata nil :f_actionInstructionMetadata nil} jproto))
    
    
    
        (set (this :f_expression) _expression)
        (set (this :f_conditionInstructionMetadata) _conditionInstructionMetadata)
        (set (this :f_actionInstructionMetadata) _actionInstructionMetadata)
    this))
    
(set jm_addParameter (fn jm_addParameter [this _type _label _optionalObjectType _parameterIsOptional]
        (JR/invoke (this :f_expression) :jm_addParameter _type _label _optionalObjectType _parameterIsOptional)
        (JR/invoke (this :f_conditionInstructionMetadata) :jm_addParameter _type _label _optionalObjectType _parameterIsOptional)
        (JR/invoke (this :f_actionInstructionMetadata) :jm_addParameter _type _label _optionalObjectType _parameterIsOptional)
        this))
    
(set jm_useStandardParameters (fn jm_useStandardParameters [this _type]
        (JR/invoke (this :f_conditionInstructionMetadata) :jm_useStandardRelationalOperatorParameters _type)
        (JR/invoke (this :f_actionInstructionMetadata) :jm_useStandardOperatorParameters _type)
        this))

(set jproto @{:java-type "GDMultipleInstructionMetadata" :java-interfaces [] :jm_addParameter jm_addParameter :types_jm_addParameter_4 ["Any" "String" "String" "String" "BOOLEAN" ]  :jm_addParameter_4 jm_addParameter :jm_useStandardParameters jm_useStandardParameters :types_jm_useStandardParameters_1 ["Any" "String" ]  :jm_useStandardParameters_1 jm_useStandardParameters})


