/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDMultipleInstructionMetadata is JObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.metadata.GDMultipleInstructionMetadata" }

  expression { _expression }
  expression=(value) { _expression = value }
  conditionInstructionMetadata { _conditionInstructionMetadata }
  conditionInstructionMetadata=(value) { _conditionInstructionMetadata = value }
  actionInstructionMetadata { _actionInstructionMetadata }
  actionInstructionMetadata=(value) { _actionInstructionMetadata = value }

  initZeroes_GDMultipleInstructionMetadata() {
    _expression = null
    _conditionInstructionMetadata = null
    _actionInstructionMetadata = null
  }
  initFields_GDMultipleInstructionMetadata() {
        
        
        
  }
    
    construct new(expression, conditionInstructionMetadata, actionInstructionMetadata) {
    initZeroes_GDMultipleInstructionMetadata()
        super()
        initFields_GDMultipleInstructionMetadata()
        _expression = expression
        _conditionInstructionMetadata = conditionInstructionMetadata
        _actionInstructionMetadata = actionInstructionMetadata
    }
    

    addParameter(type, label, optionalObjectType, parameterIsOptional) {
        _expression.addParameter(type, label, optionalObjectType, parameterIsOptional)
        _conditionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional)
        _actionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional)
        return this
    }
    

    useStandardParameters(type) {
        _conditionInstructionMetadata.useStandardRelationalOperatorParameters(type)
        _actionInstructionMetadata.useStandardOperatorParameters(type)
        return this
    }
}


