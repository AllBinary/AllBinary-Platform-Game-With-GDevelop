/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDBehaviorMetadata is JObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata" }

    static RETURN_ { "Return " }
    static COMPARE_ { "Compare " }
  commonSeps { _commonSeps }
  commonSeps=(value) { _commonSeps = value }
  parameterFactory { _parameterFactory }
  parameterFactory=(value) { _parameterFactory = value }
  extensionNamespace { _extensionNamespace }
  extensionNamespace=(value) { _extensionNamespace = value }
  aname { _aname }
  aname=(value) { _aname = value }
  fullname { _fullname }
  fullname=(value) { _fullname = value }
  defaultName { _defaultName }
  defaultName=(value) { _defaultName = value }
  description { _description }
  description=(value) { _description = value }
  group { _group }
  group=(value) { _group = value }
  icon24x24 { _icon24x24 }
  icon24x24=(value) { _icon24x24 = value }
  className { _className }
  className=(value) { _className = value }
  behavior { _behavior }
  behavior=(value) { _behavior = value }
  behaviorsSharedData { _behaviorsSharedData }
  behaviorsSharedData=(value) { _behaviorsSharedData = value }
  conditionInstructionMetadataList { _conditionInstructionMetadataList }
  conditionInstructionMetadataList=(value) { _conditionInstructionMetadataList = value }
  actionInstructionMetadataList { _actionInstructionMetadataList }
  actionInstructionMetadataList=(value) { _actionInstructionMetadataList = value }
  nameToConditionInstructionMetadataMap { _nameToConditionInstructionMetadataMap }
  nameToConditionInstructionMetadataMap=(value) { _nameToConditionInstructionMetadataMap = value }
  nameToActionInstructionMetadataMap { _nameToActionInstructionMetadataMap }
  nameToActionInstructionMetadataMap=(value) { _nameToActionInstructionMetadataMap = value }
  nameToExpressionMetadataMap { _nameToExpressionMetadataMap }
  nameToExpressionMetadataMap=(value) { _nameToExpressionMetadataMap = value }
  nameToStrExpressionMetadataMap { _nameToStrExpressionMetadataMap }
  nameToStrExpressionMetadataMap=(value) { _nameToStrExpressionMetadataMap = value }

  initZeroes_GDBehaviorMetadata() {
    _commonSeps = null
    _parameterFactory = null
    _extensionNamespace = null
    _aname = null
    _fullname = null
    _defaultName = null
    _description = null
    _group = null
    _icon24x24 = null
    _className = null
    _behavior = null
    _behaviorsSharedData = null
    _conditionInstructionMetadataList = null
    _actionInstructionMetadataList = null
    _nameToConditionInstructionMetadataMap = null
    _nameToActionInstructionMetadataMap = null
    _nameToExpressionMetadataMap = null
    _nameToStrExpressionMetadataMap = null
  }
  initFields_GDBehaviorMetadata() {
        _commonSeps = CommonSeps.getInstance()
        _parameterFactory = GDParameterFactory.getInstance()
        
        
        
        
        
        
        
        
        
        
        _conditionInstructionMetadataList = BasicArrayListD.new()
        _actionInstructionMetadataList = BasicArrayListD.new()
        _nameToConditionInstructionMetadataMap = ABHashMap.new()
        _nameToActionInstructionMetadataMap = ABHashMap.new()
        _nameToExpressionMetadataMap = ABHashMap.new()
        _nameToStrExpressionMetadataMap = ABHashMap.new()
  }
    
    construct new(extensionNamespace, name, fullname, defaultName, description, group, icon24x24, className, behavior, behaviorsSharedData) {
    initZeroes_GDBehaviorMetadata()
        super()
        initFields_GDBehaviorMetadata()
        _extensionNamespace = extensionNamespace
        _aname = name
        _fullname = fullname
        _defaultName = defaultName
        _description = description
        _group = group
        _icon24x24 = icon24x24
        _className = className
        _behavior = behavior
        _behaviorsSharedData = behaviorsSharedData
    }
    

    addCondition(name, fullname, description, sentence, group, icon, smallicon) {
        var nameWithNamespace = (_extensionNamespace.isEmpty ? name : JR.str(_extensionNamespace) + JR.str(name))
        var instructionMetadata = GDInstructionMetadata.new(_extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        _conditionInstructionMetadataList.add(instructionMetadata)
        return instructionMetadata
    }
    

    addAction(name, fullname, description, sentence, group, icon, smallicon) {
        var nameWithNamespace = (_extensionNamespace.isEmpty ? name : JR.str(_extensionNamespace) + JR.str(name))
        var instructionMetadata = GDInstructionMetadata.new(_extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        _actionInstructionMetadataList.add(instructionMetadata)
        return instructionMetadata
    }
    

    addScopedCondition(name, fullname, description, sentence, group, icon, smallicon) {
        var nameWithNamespace = JR.objectString(StringBuilder.new().append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name))
        var instructionMetadata = GDInstructionMetadata.new(_extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        _nameToConditionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata)
        return instructionMetadata
    }
    

    addScopedAction(name, fullname, description, sentence, group, icon, smallicon) {
        var nameWithNamespace = JR.objectString(StringBuilder.new().append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name))
        var instructionMetadata = GDInstructionMetadata.new(_extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        _nameToActionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata)
        return instructionMetadata
    }
    

    addExpression(name, fullname, description, group, smallicon) {
        var expressionMetadata = GDExpressionMetadata.new(_parameterFactory.NUMBER, _extensionNamespace, name, fullname, description, group, smallicon)
        _nameToExpressionMetadataMap.put(name, expressionMetadata)
        return expressionMetadata
    }
    

    addStrExpression(name, fullname, description, group, smallicon) {
        var expressionMetadata = GDExpressionMetadata.new(_parameterFactory.STRING, _extensionNamespace, name, fullname, description, group, smallicon)
        _nameToStrExpressionMetadataMap.put(name, expressionMetadata)
        return expressionMetadata
    }
    

    addExpressionAndConditionAndAction(type, name, fullname, descriptionSubject, sentenceName, group, icon) {
        var expression = (((type == _parameterFactory.NUMBER)) ? this.addExpression(name, fullname, JR.objectString(StringBuilder.new().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(_commonSeps.PERIOD)), group, icon) : this.addStrExpression(name, fullname, JR.objectString(StringBuilder.new().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(_commonSeps.PERIOD)), group, icon))
        var conditionInstructionMetadata = this.addScopedCondition(name, fullname, JR.objectString(StringBuilder.new().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(_commonSeps.PERIOD)), sentenceName, group, icon, icon)
        var actionInstructionMetadata = this.addScopedAction("Set" + JR.str(name), fullname, JR.objectString(StringBuilder.new().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(_commonSeps.PERIOD)), sentenceName, group, icon, icon)
        return GDMultipleInstructionMetadata.new(expression, conditionInstructionMetadata, actionInstructionMetadata)
    }
    

    getName() {
        return _behavior.type
    }
}

import "../../../../../../org/allbinary/gdevelop/extensions/GDPlatformExtension" for GDPlatformExtension
import "../../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../../org/allbinary/util/ABHashMap" for ABHashMap
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../../java/lang/StringBuilder" for StringBuilder
import "./GDParameterFactory" for GDParameterFactory
import "./GDInstructionMetadata" for GDInstructionMetadata
import "./GDExpressionMetadata" for GDExpressionMetadata
import "./GDMultipleInstructionMetadata" for GDMultipleInstructionMetadata

