#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

mutable struct GDMultipleInstructionMetadata <: JObject
    expression::Any
    conditionInstructionMetadata::Any
    actionInstructionMetadata::Any
    GDMultipleInstructionMetadata() = new(nothing, nothing, nothing)
end


function initFieldsGDMultipleInstructionMetadata(this::GDMultipleInstructionMetadata)
    
    
    
    nothing
end


function initGDMultipleInstructionMetadata(this::GDMultipleInstructionMetadata, expression::jOverloadType(:GDExpressionMetadata), conditionInstructionMetadata::jOverloadType(:GDInstructionMetadata), actionInstructionMetadata::jOverloadType(:GDInstructionMetadata))
        initFieldsGDMultipleInstructionMetadata(this)
        this.expression = expression
        this.conditionInstructionMetadata = conditionInstructionMetadata
        this.actionInstructionMetadata = actionInstructionMetadata
        nothing
end

function newGDMultipleInstructionMetadata(expression::jOverloadType(:GDExpressionMetadata), conditionInstructionMetadata::jOverloadType(:GDInstructionMetadata), actionInstructionMetadata::jOverloadType(:GDInstructionMetadata))
    initializeJavaClass(GDMultipleInstructionMetadata)
    this = GDMultipleInstructionMetadata()
    initGDMultipleInstructionMetadata(this, expression, conditionInstructionMetadata, actionInstructionMetadata)
    this
end


function addParameter(this::GDMultipleInstructionMetadata, type_, label, optionalObjectType, parameterIsOptional)
        AllBinary.addParameter(this.expression, type_, label, optionalObjectType, parameterIsOptional)
        AllBinary.addParameter(this.conditionInstructionMetadata, type_, label, optionalObjectType, parameterIsOptional)
        AllBinary.addParameter(this.actionInstructionMetadata, type_, label, optionalObjectType, parameterIsOptional)
        return this
end


function useStandardParameters(this::GDMultipleInstructionMetadata, type_)
        AllBinary.useStandardRelationalOperatorParameters(this.conditionInstructionMetadata, type_)
        AllBinary.useStandardOperatorParameters(this.actionInstructionMetadata, type_)
        return this
end

