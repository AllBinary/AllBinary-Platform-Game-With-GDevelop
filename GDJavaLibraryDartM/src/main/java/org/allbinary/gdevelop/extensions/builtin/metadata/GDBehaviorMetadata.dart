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
import 'package:allbinary/org/allbinary/gdevelop/extensions/GDPlatformExtension.dart';
import 'package:allbinary/org/allbinary/gdevelop/project/GDProjectBehavior.dart';
import 'package:allbinary/org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/util/ABHashMap.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/metadata/GDMultipleInstructionMetadata.dart';

class GDBehaviorMetadata {
    static const String RETURN_ = "Return ";
    static const String COMPARE_ = "Compare ";
    late CommonSeps commonSeps;
    late GDParameterFactory parameterFactory;
    dynamic extensionNamespace;
    late String aname;
    late String fullname;
    late String defaultName;
    late String description;
    late String group;
    late String icon24x24;
    late String className;
    late GDProjectBehavior behavior;
    late GDProjectBehaviorsSharedData behaviorsSharedData;
    late BasicArrayList conditionInstructionMetadataList;
    late BasicArrayList actionInstructionMetadataList;
    late ABHashMap nameToConditionInstructionMetadataMap;
    late ABHashMap nameToActionInstructionMetadataMap;
    late ABHashMap nameToExpressionMetadataMap;
    late ABHashMap nameToStrExpressionMetadataMap;

    // Java field initializers run after the base constructor
    void initFieldsGDBehaviorMetadata() {
    this.commonSeps = CommonSeps.getInstance();
    this.parameterFactory = GDParameterFactory.getInstance();
    
    
    
    
    
    
    
    
    
    
    this.conditionInstructionMetadataList = BasicArrayListD();
    this.actionInstructionMetadataList = BasicArrayListD();
    this.nameToConditionInstructionMetadataMap = ABHashMap();
    this.nameToActionInstructionMetadataMap = ABHashMap();
    this.nameToExpressionMetadataMap = ABHashMap();
    this.nameToStrExpressionMetadataMap = ABHashMap();
    }
    

    GDBehaviorMetadata(String extensionNamespace, String name, String fullname, String defaultName, String description, String group, String icon24x24, String className, GDProjectBehavior behavior, GDProjectBehaviorsSharedData behaviorsSharedData) {
        this.initFieldsGDBehaviorMetadata();
        this.extensionNamespace = extensionNamespace;
        this.aname = name;
        this.fullname = fullname;
        this.defaultName = defaultName;
        this.description = description;
        this.group = group;
        this.icon24x24 = icon24x24;
        this.className = className;
        this.behavior = behavior;
        this.behaviorsSharedData = behaviorsSharedData;
    }
    

    GDInstructionMetadata addCondition(String name, String fullname, String description, String sentence, String group, String icon, String smallicon) {
        final String nameWithNamespace = (this.extensionNamespace.isEmpty ? name : jstr(this.extensionNamespace) + jstr(name));
        final GDInstructionMetadata instructionMetadata = GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.conditionInstructionMetadataList.add(instructionMetadata);
        return instructionMetadata;
    }
    

    GDInstructionMetadata addAction(String name, String fullname, String description, String sentence, String group, String icon, String smallicon) {
        final String nameWithNamespace = (this.extensionNamespace.isEmpty ? name : jstr(this.extensionNamespace) + jstr(name));
        final GDInstructionMetadata instructionMetadata = GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.actionInstructionMetadataList.add(instructionMetadata);
        return instructionMetadata;
    }
    

    GDInstructionMetadata addScopedCondition(String name, String fullname, String description, String sentence, String group, String icon, String smallicon) {
        final String nameWithNamespace = StringBuilder().append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name).toString();
        final GDInstructionMetadata instructionMetadata = GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.nameToConditionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata);
        return instructionMetadata;
    }
    

    GDInstructionMetadata addScopedAction(String name, String fullname, String description, String sentence, String group, String icon, String smallicon) {
        final String nameWithNamespace = StringBuilder().append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name).toString();
        final GDInstructionMetadata instructionMetadata = GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.nameToActionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata);
        return instructionMetadata;
    }
    

    GDExpressionMetadata addExpression(String name, String fullname, String description, String group, String smallicon) {
        final GDExpressionMetadata expressionMetadata = GDExpressionMetadata(this.parameterFactory.NUMBER, this.extensionNamespace, name, fullname, description, group, smallicon);
        this.nameToExpressionMetadataMap.put(name, expressionMetadata);
        return expressionMetadata;
    }
    

    GDExpressionMetadata addStrExpression(String name, String fullname, String description, String group, String smallicon) {
        final GDExpressionMetadata expressionMetadata = GDExpressionMetadata(this.parameterFactory.STRING, this.extensionNamespace, name, fullname, description, group, smallicon);
        this.nameToStrExpressionMetadataMap.put(name, expressionMetadata);
        return expressionMetadata;
    }
    

    GDMultipleInstructionMetadata addExpressionAndConditionAndAction(String type, String name, String fullname, String descriptionSubject, String sentenceName, String group, String icon) {
        final GDExpressionMetadata expression = ((type == this.parameterFactory.NUMBER) ? this.addExpression(name, fullname, StringBuilder().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(this.commonSeps.PERIOD).toString(), group, icon) : this.addStrExpression(name, fullname, StringBuilder().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(this.commonSeps.PERIOD).toString(), group, icon));
        final GDInstructionMetadata conditionInstructionMetadata = this.addScopedCondition(name, fullname, StringBuilder().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(this.commonSeps.PERIOD).toString(), sentenceName, group, icon, icon);
        final GDInstructionMetadata actionInstructionMetadata = this.addScopedAction("Set" + jstr(name), fullname, StringBuilder().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(this.commonSeps.PERIOD).toString(), sentenceName, group, icon, icon);
        return GDMultipleInstructionMetadata(expression, conditionInstructionMetadata, actionInstructionMetadata);
    }
    

    String getName() {
        return this.behavior.type;
    }
}

