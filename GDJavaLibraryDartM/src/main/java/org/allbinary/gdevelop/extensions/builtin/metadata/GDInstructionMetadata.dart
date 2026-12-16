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
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/metadata/GDExtraInformation.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.dart';

class GDInstructionMetadata {
    static const String u_PARAM = "_PARAM";
    static const String u_OF_PARAM0_ = " of _PARAM0_ ";
    late GDParameterFactory parameterFactory;
    late CommonSeps commonSeps;
    late StringUtil stringUtil;
    dynamic name;
    late String fullname;
    late String description;
    late String sentence;
    late String group;
    late String icon;
    late String smallIcon;
    late String extensionNamespace;
    late String helpPath;
    bool canHaveSubInstructions = false;
    bool isPrivate = false;
    bool objectInstruction = false;
    bool behaviorInstruction = false;
    late GDExtraInformation codeExtraInformation;
    late BasicArrayList parameterList;
    bool hidden = false;
    int usageComplexity = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDInstructionMetadata() {
    this.parameterFactory = GDParameterFactory.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.stringUtil = StringUtil.getInstance();
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.codeExtraInformation = GDExtraInformation();
    this.parameterList = BasicArrayListD();
    
    this.usageComplexity = 5;
    }
    

    GDInstructionMetadata(String extensionNamespace, String name, String fullname, String description, String sentence, String group, String icon, String smallIcon) {
        this.initFieldsGDInstructionMetadata();
        this.extensionNamespace = extensionNamespace;
        this.name = name;
        this.fullname = fullname;
        this.description = description;
        this.sentence = sentence;
        this.group = group;
        this.icon = icon;
        this.smallIcon = smallIcon;
        this.helpPath = this.stringUtil.EMPTY_STRING;
        this.canHaveSubInstructions = false;
        this.hidden = false;
        this.isPrivate = false;
        this.objectInstruction = false;
        this.behaviorInstruction = false;
    }
    

    GDInstructionMetadata addParameter(String type, String description, String optionalObjectType, bool parameterIsOptional) {
        final String supplementaryInformation = ((this.parameterFactory.isObject(type) || this.parameterFactory.isBehavior(type)) ? ((optionalObjectType.isEmpty ? this.stringUtil.EMPTY_STRING : this.extensionNamespace + optionalObjectType)) : optionalObjectType);
        final GDParameterMetadata parameterMetadata = GDParameterMetadata(type, supplementaryInformation, parameterIsOptional, description, false);
        this.parameterList.add(parameterMetadata);
        return this;
    }
    

    GDInstructionMetadata addCodeOnlyParameter(String type, String supplementaryInformation) {
        final GDParameterMetadata parameterMetadata = GDParameterMetadata(type, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, false);
        this.parameterList.add(parameterMetadata);
        return this;
    }
    

    GDInstructionMetadata useStandardRelationalOperatorParameters(String type) {
        this.codeExtraInformation.setManipulatedType(type);
        this.addParameter(this.parameterFactory.RELATIONAL_OPERATOR, "Sign of the test", StringUtil.getInstance().NULL_STRING, false);
        this.addParameter((type == this.parameterFactory.NUMBER ? this.parameterFactory.EXPRESSION : type), "Value to compare", StringUtil.getInstance().NULL_STRING, false);
        final int operatorParamIndex = (this.parameterList.size() - 2).toInt();
        final int valueParamIndex = (this.parameterList.size() - 1).toInt();
        if (this.objectInstruction || this.behaviorInstruction) {
            final StringBuilder stringBuilder = StringBuilder();
            stringBuilder.append(this.sentence);
            stringBuilder.append(GDInstructionMetadata.u_OF_PARAM0_);
            stringBuilder.append(GDInstructionMetadata.u_PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata.u_PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            this.sentence = stringBuilder.toString();
        } else {
            final StringBuilder stringBuilder = StringBuilder();
            stringBuilder.append(this.sentence);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata.u_PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata.u_PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            this.sentence = stringBuilder.toString();
        }
        return this;
    }
    

    GDInstructionMetadata setParameterLongDescription(String longDescription) {
        if (this.parameterList.size() > 0) {
            final GDParameterMetadata gdParameterMetadata = jJavaCast<GDParameterMetadata>(this.parameterList.get((this.parameterList.size() - 1).toInt()));
            gdParameterMetadata.setLongDescription(longDescription);
        }
        return this;
    }
    

    GDInstructionMetadata setDefaultValue(String defaultValue) {
        if (this.parameterList.size() > 0) {
            final GDParameterMetadata gdParameterMetadata = jJavaCast<GDParameterMetadata>(this.parameterList.get((this.parameterList.size() - 1).toInt()));
            gdParameterMetadata.setDefaultValue(defaultValue);
        }
        return this;
    }
    

    GDInstructionMetadata setHidden() {
        this.hidden = true;
        return this;
    }
    

    GDInstructionMetadata useStandardOperatorParameters(String type) {
        this.codeExtraInformation.setManipulatedType(type);
        this.addParameter(this.parameterFactory.OPERATOR, "Modification's sign", StringUtil.getInstance().NULL_STRING, false);
        this.addParameter((type == this.parameterFactory.NUMBER ? this.parameterFactory.EXPRESSION : type), "Value", StringUtil.getInstance().NULL_STRING, false);
        final int operatorParamIndex = (this.parameterList.size() - 2).toInt();
        final int valueParamIndex = (this.parameterList.size() - 1).toInt();
        if (this.objectInstruction || this.behaviorInstruction) {
            final StringBuilder stringBuilder = StringBuilder();
            stringBuilder.append("Change ");
            stringBuilder.append(this.sentence);
            stringBuilder.append(" of _PARAM0_: ");
            stringBuilder.append(GDInstructionMetadata.u_PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata.u_PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            this.sentence = stringBuilder.toString();
        } else {
            final StringBuilder stringBuilder = StringBuilder();
            stringBuilder.append("Change ");
            stringBuilder.append(this.sentence);
            stringBuilder.append(": ");
            stringBuilder.append(GDInstructionMetadata.u_PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata.u_PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            this.sentence = stringBuilder.toString();
        }
        return this;
    }
    

    GDInstructionMetadata markAsSimple() {
        this.usageComplexity = 2;
        return this;
    }
    

    GDInstructionMetadata markAsAdvanced() {
        this.usageComplexity = 7;
        return this;
    }
    

    GDInstructionMetadata markAsComplex() {
        this.usageComplexity = 9;
        return this;
    }
}

