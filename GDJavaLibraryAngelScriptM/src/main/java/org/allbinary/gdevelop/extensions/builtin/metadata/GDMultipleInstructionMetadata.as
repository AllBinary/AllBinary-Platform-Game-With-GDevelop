/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

class GDMultipleInstructionMetadata : JObjectBase
{
    GDExpressionMetadata@ expression;
    GDInstructionMetadata@ conditionInstructionMetadata;
    GDInstructionMetadata@ actionInstructionMetadata;
    

    GDMultipleInstructionMetadata@ jinit_GDMultipleInstructionMetadata(GDExpressionMetadata@ expression, GDInstructionMetadata@ conditionInstructionMetadata, GDInstructionMetadata@ actionInstructionMetadata)
    {
        @this.expression = expression;
        @this.conditionInstructionMetadata = conditionInstructionMetadata;
        @this.actionInstructionMetadata = actionInstructionMetadata;
        return this;
    }
    

    GDMultipleInstructionMetadata@ addParameter(string type, string label, string optionalObjectType, bool parameterIsOptional)
    {
        this.expression.addParameter(type, label, optionalObjectType, parameterIsOptional);
        this.conditionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional);
        this.actionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional);
        return this;
    }
    

    GDMultipleInstructionMetadata@ useStandardParameters(string type)
    {
        this.conditionInstructionMetadata.useStandardRelationalOperatorParameters(type);
        this.actionInstructionMetadata.useStandardOperatorParameters(type);
        return this;
    }
}

