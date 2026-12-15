/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;

namespace org.allbinary.gdevelop.extensions.builtin.metadata;

public class GDMultipleInstructionMetadata
{
    public readonly GDExpressionMetadata expression;
    public readonly GDInstructionMetadata conditionInstructionMetadata;
    public readonly GDInstructionMetadata actionInstructionMetadata;
    public GDMultipleInstructionMetadata(GDExpressionMetadata expression, GDInstructionMetadata conditionInstructionMetadata, GDInstructionMetadata actionInstructionMetadata)
    {
        this.expression = expression;
        this.conditionInstructionMetadata = conditionInstructionMetadata;
        this.actionInstructionMetadata = actionInstructionMetadata;
    }

    public virtual GDMultipleInstructionMetadata addParameter(string type, string label, string optionalObjectType, bool parameterIsOptional)
    {
        this.expression.addParameter(type, label, optionalObjectType, parameterIsOptional);
        this.conditionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional);
        this.actionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional);
        return this;
    }

    public virtual GDMultipleInstructionMetadata useStandardParameters(string type)
    {
        this.conditionInstructionMetadata.useStandardRelationalOperatorParameters(type);
        this.actionInstructionMetadata.useStandardOperatorParameters(type);
        return this;
    }

}

