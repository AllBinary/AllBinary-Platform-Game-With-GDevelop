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
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';

class GDParameterMetadata {
    late String type;
    late String supplementaryInformation;
    bool optional = false;
    late String description;
    bool codeOnly = false;
    late String longDescription;
    late String defaultValue;
    dynamic name;

    // Java field initializers run after the base constructor
    void initFieldsGDParameterMetadata() {
    
    
    
    
    
    this.longDescription = StringUtil.getInstance().EMPTY_STRING;
    this.defaultValue = StringUtil.getInstance().EMPTY_STRING;
    this.name = StringUtil.getInstance().EMPTY_STRING;
    }
    

    GDParameterMetadata(String type, String supplementaryInformation, bool optional, String description, bool codeOnly) {
        this.initFieldsGDParameterMetadata();
        this.type = type;
        this.supplementaryInformation = supplementaryInformation;
        this.optional = optional;
        this.description = description;
        this.codeOnly = codeOnly;
    }
    

    GDParameterMetadata setLongDescription(String longDescription) {
        this.longDescription = longDescription;
        return this;
    }
    

    GDParameterMetadata setDefaultValue(String defaultValue) {
        this.defaultValue = defaultValue;
        return this;
    }
}

