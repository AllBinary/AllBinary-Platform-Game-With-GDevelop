/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

@global export class GDMultipleInstructionMetadata extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.metadata.GDMultipleInstructionMetadata";
    }
    expression: GDExpressionMetadata | null = null;
    conditionInstructionMetadata: GDInstructionMetadata | null = null;
    actionInstructionMetadata: GDInstructionMetadata | null = null;

    jfields_GDMultipleInstructionMetadata(): void {
    
    
    
    }
    

    jinit_GDMultipleInstructionMetadata_3(expression: GDExpressionMetadata | null, conditionInstructionMetadata: GDInstructionMetadata | null, actionInstructionMetadata: GDInstructionMetadata | null): GDMultipleInstructionMetadata {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDMultipleInstructionMetadata();
        this.expression = expression;
        this.conditionInstructionMetadata = conditionInstructionMetadata;
        this.actionInstructionMetadata = actionInstructionMetadata;
        return this;
    }
    

    addParameter(type: string | null, label: string | null, optionalObjectType: string | null, parameterIsOptional: bool): GDMultipleInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        this.expression!.addParameter(type, label, optionalObjectType, parameterIsOptional); if (JThrowable.pending !== null) return null;
        this.conditionInstructionMetadata!.addParameter(type, label, optionalObjectType, parameterIsOptional); if (JThrowable.pending !== null) return null;
        this.actionInstructionMetadata!.addParameter(type, label, optionalObjectType, parameterIsOptional); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    useStandardParameters(type: string | null): GDMultipleInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        this.conditionInstructionMetadata!.useStandardRelationalOperatorParameters(type); if (JThrowable.pending !== null) return null;
        this.actionInstructionMetadata!.useStandardOperatorParameters(type); if (JThrowable.pending !== null) return null;
        return this;
    }
}

