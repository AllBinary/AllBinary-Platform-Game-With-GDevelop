/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

::GDMultipleInstructionMetadata <- class(::JObject) {
    static jclassname = "GDMultipleInstructionMetadata";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.metadata";
    static jinterfaces = " ";
    expression = null;
    conditionInstructionMetadata = null;
    actionInstructionMetadata = null;

    function initFields_GDMultipleInstructionMetadata() {
        ;
        ;
        ;
    }
    

    function jinit_GDMultipleInstructionMetadata_3(expression, conditionInstructionMetadata, actionInstructionMetadata) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDMultipleInstructionMetadata();
        this.expression = expression;
        this.conditionInstructionMetadata = conditionInstructionMetadata;
        this.actionInstructionMetadata = actionInstructionMetadata;
        return this;
    }
    

    function addParameter_4(type_, label, optionalObjectType, parameterIsOptional) {
        this.expression.addParameter_4(type_, label, optionalObjectType, parameterIsOptional);
        this.conditionInstructionMetadata.addParameter_4(type_, label, optionalObjectType, parameterIsOptional);
        this.actionInstructionMetadata.addParameter_4(type_, label, optionalObjectType, parameterIsOptional);
        return this;
    }
    

    function useStandardParameters_1(type_) {
        this.conditionInstructionMetadata.useStandardRelationalOperatorParameters_1(type_);
        this.actionInstructionMetadata.useStandardOperatorParameters_1(type_);
        return this;
    }
}


