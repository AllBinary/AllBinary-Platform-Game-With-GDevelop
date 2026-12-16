/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_metadata_GDMultipleInstructionMetadata;

import jall;
static import org_allbinary_gdevelop_extensions_builtin_metadata_GDExpressionMetadata;
static import org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata;

class GDMultipleInstructionMetadata : JObjectBase
{
    alias GDExpressionMetadata = org_allbinary_gdevelop_extensions_builtin_metadata_GDExpressionMetadata.GDExpressionMetadata;
    alias GDInstructionMetadata = org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata.GDInstructionMetadata;
    GDExpressionMetadata expression;
    GDInstructionMetadata conditionInstructionMetadata;
    GDInstructionMetadata actionInstructionMetadata;
    

    this(GDExpressionMetadata expression, GDInstructionMetadata conditionInstructionMetadata, GDInstructionMetadata actionInstructionMetadata)
    {
        this.expression = expression;
        this.conditionInstructionMetadata = conditionInstructionMetadata;
        this.actionInstructionMetadata = actionInstructionMetadata;
    }
    

    GDMultipleInstructionMetadata addParameter(string type, string label, string optionalObjectType, bool parameterIsOptional)
    {
        this.expression.addParameter(type, label, optionalObjectType, parameterIsOptional);
        this.conditionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional);
        this.actionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional);
        return this;
    }
    

    GDMultipleInstructionMetadata useStandardParameters(string type)
    {
        this.conditionInstructionMetadata.useStandardRelationalOperatorParameters(type);
        this.actionInstructionMetadata.useStandardOperatorParameters(type);
        return this;
    }
}

