/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions.builtin.metadata;


class GDMultipleInstructionMetadata {
    public final expression : GDExpressionMetadata;
    public final conditionInstructionMetadata : GDInstructionMetadata;
    public final actionInstructionMetadata : GDInstructionMetadata;
    public function new(expression : GDExpressionMetadata, conditionInstructionMetadata : GDInstructionMetadata, actionInstructionMetadata : GDInstructionMetadata) {
        this.expression = expression;
        this.conditionInstructionMetadata = conditionInstructionMetadata;
        this.actionInstructionMetadata = actionInstructionMetadata;
    }

    public function addParameter(type : String, label : String, optionalObjectType : String, parameterIsOptional : Bool) : GDMultipleInstructionMetadata {
        this.expression.addParameter(type, label, optionalObjectType, parameterIsOptional);
        this.conditionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional);
        this.actionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional);
        return this;
    }

    public function useStandardParameters(type : String) : GDMultipleInstructionMetadata {
        this.conditionInstructionMetadata.useStandardRelationalOperatorParameters(type);
        this.actionInstructionMetadata.useStandardOperatorParameters(type);
        return this;
    }

}

