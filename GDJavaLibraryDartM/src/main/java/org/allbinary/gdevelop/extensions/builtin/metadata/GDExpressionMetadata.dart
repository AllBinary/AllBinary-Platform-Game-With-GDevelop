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
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.dart';

class GDExpressionMetadata {
    late StringUtil stringUtil;
    late GDParameterFactory parameterFactory;
    late String returnType;
    late String fullname;
    late String description;
    late String group;
    late String smallIconFilename;
    late String extensionNamespace;
    bool isPrivate = false;
    late BasicArrayList parameterMetadataList;
    bool shown = false;
    late String helpPath;

    // Java field initializers run after the base constructor
    void initFieldsGDExpressionMetadata() {
    this.stringUtil = StringUtil.getInstance();
    this.parameterFactory = GDParameterFactory.getInstance();
    
    
    
    
    
    
    
    this.parameterMetadataList = BasicArrayListD();
    
    this.helpPath = StringUtil.getInstance().EMPTY_STRING;
    }
    

    GDExpressionMetadata(String returnType, String extensionNamespace, String name, String fullname, String description, String group, String smallicon) {
        this.initFieldsGDExpressionMetadata();
        this.returnType = returnType;
        this.extensionNamespace = extensionNamespace;
        this.fullname = fullname;
        this.description = description;
        this.group = group;
        this.shown = true;
        this.smallIconFilename = smallicon;
        this.isPrivate = false;
    }
    

    GDExpressionMetadata addParameter(String type, String description, String optionalObjectType, bool parameterIsOptional) {
        final String supplementaryInformation = ((this.parameterFactory.isObject(type) || this.parameterFactory.isBehavior(type)) ? ((optionalObjectType.isEmpty ? this.stringUtil.EMPTY_STRING : this.extensionNamespace + optionalObjectType)) : optionalObjectType);
        final GDParameterMetadata parameterMetadata = GDParameterMetadata(type, supplementaryInformation, parameterIsOptional, description, false);
        this.parameterMetadataList.add(parameterMetadata);
        return this;
    }
    

    GDExpressionMetadata addCodeOnlyParameter(String type, String supplementaryInformation) {
        final GDParameterMetadata parameterMetadata = GDParameterMetadata(type, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, true);
        this.parameterMetadataList.add(parameterMetadata);
        return this;
    }
    

    GDExpressionMetadata setHidden() {
        this.shown = false;
        return this;
    }
}

