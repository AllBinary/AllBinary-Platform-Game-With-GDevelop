/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.extensions.builtin.metadata

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.dart';

class GDMultipleInstructionMetadata {
    late GDExpressionMetadata expression;
    late GDInstructionMetadata conditionInstructionMetadata;
    late GDInstructionMetadata actionInstructionMetadata;

    // Java field initializers run after the base constructor
    void initFieldsGDMultipleInstructionMetadata() {
    
    
    
    }
    

    GDMultipleInstructionMetadata(GDExpressionMetadata expression, GDInstructionMetadata conditionInstructionMetadata, GDInstructionMetadata actionInstructionMetadata) {
        this.initFieldsGDMultipleInstructionMetadata();
        this.expression = expression;
        this.conditionInstructionMetadata = conditionInstructionMetadata;
        this.actionInstructionMetadata = actionInstructionMetadata;
    }
    

    GDMultipleInstructionMetadata addParameter(String type, String label, String optionalObjectType, bool parameterIsOptional) {
        this.expression.addParameter(type, label, optionalObjectType, parameterIsOptional);
        this.conditionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional);
        this.actionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional);
        return this;
    }
    

    GDMultipleInstructionMetadata useStandardParameters(String type) {
        this.conditionInstructionMetadata.useStandardRelationalOperatorParameters(type);
        this.actionInstructionMetadata.useStandardOperatorParameters(type);
        return this;
    }
}

