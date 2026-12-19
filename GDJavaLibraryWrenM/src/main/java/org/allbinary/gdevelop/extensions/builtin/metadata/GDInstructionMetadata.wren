/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDInstructionMetadata is JObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata" }

    static u_PARAM { "_PARAM" }
    static u_OF_PARAM0_ { " of _PARAM0_ " }
  parameterFactory { _parameterFactory }
  parameterFactory=(value) { _parameterFactory = value }
  commonSeps { _commonSeps }
  commonSeps=(value) { _commonSeps = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  name { _name }
  name=(value) { _name = value }
  fullname { _fullname }
  fullname=(value) { _fullname = value }
  description { _description }
  description=(value) { _description = value }
  sentence { _sentence }
  sentence=(value) { _sentence = value }
  group { _group }
  group=(value) { _group = value }
  icon { _icon }
  icon=(value) { _icon = value }
  smallIcon { _smallIcon }
  smallIcon=(value) { _smallIcon = value }
  extensionNamespace { _extensionNamespace }
  extensionNamespace=(value) { _extensionNamespace = value }
  helpPath { _helpPath }
  helpPath=(value) { _helpPath = value }
  canHaveSubInstructions { _canHaveSubInstructions }
  canHaveSubInstructions=(value) { _canHaveSubInstructions = value }
  isPrivate { _isPrivate }
  isPrivate=(value) { _isPrivate = value }
  objectInstruction { _objectInstruction }
  objectInstruction=(value) { _objectInstruction = value }
  behaviorInstruction { _behaviorInstruction }
  behaviorInstruction=(value) { _behaviorInstruction = value }
  codeExtraInformation { _codeExtraInformation }
  codeExtraInformation=(value) { _codeExtraInformation = value }
  parameterList { _parameterList }
  parameterList=(value) { _parameterList = value }
  hidden { _hidden }
  hidden=(value) { _hidden = value }
  usageComplexity { _usageComplexity }
  usageComplexity=(value) { _usageComplexity = value }

  initZeroes_GDInstructionMetadata() {
    _parameterFactory = null
    _commonSeps = null
    _stringUtil = null
    _name = null
    _fullname = null
    _description = null
    _sentence = null
    _group = null
    _icon = null
    _smallIcon = null
    _extensionNamespace = null
    _helpPath = null
    _canHaveSubInstructions = false
    _isPrivate = false
    _objectInstruction = false
    _behaviorInstruction = false
    _codeExtraInformation = null
    _parameterList = null
    _hidden = false
    _usageComplexity = 0
  }
  initFields_GDInstructionMetadata() {
        _parameterFactory = GDParameterFactory.getInstance()
        _commonSeps = CommonSeps.getInstance()
        _stringUtil = StringUtil.getInstance()
        
        
        
        
        
        
        
        
        
        
        
        
        
        _codeExtraInformation = GDExtraInformation.new()
        _parameterList = BasicArrayListD.new()
        
        _usageComplexity = 5
  }
    
    construct new(extensionNamespace, name, fullname, description, sentence, group, icon, smallIcon) {
    initZeroes_GDInstructionMetadata()
        super()
        initFields_GDInstructionMetadata()
        _extensionNamespace = extensionNamespace
        _name = name
        _fullname = fullname
        _description = description
        _sentence = sentence
        _group = group
        _icon = icon
        _smallIcon = smallIcon
        _helpPath = _stringUtil.EMPTY_STRING
        _canHaveSubInstructions = false
        _hidden = false
        _isPrivate = false
        _objectInstruction = false
        _behaviorInstruction = false
    }
    

    addParameter(type, description, optionalObjectType, parameterIsOptional) {
        var supplementaryInformation = (((_parameterFactory.isObject(type) || _parameterFactory.isBehavior(type))) ? ((optionalObjectType.isEmpty ? _stringUtil.EMPTY_STRING : JR.str(_extensionNamespace) + JR.str(optionalObjectType))) : optionalObjectType)
        var parameterMetadata = GDParameterMetadata.new(type, supplementaryInformation, parameterIsOptional, description, false)
        _parameterList.add(parameterMetadata)
        return this
    }
    

    addCodeOnlyParameter(type, supplementaryInformation) {
        var parameterMetadata = GDParameterMetadata.new(type, supplementaryInformation, false, _stringUtil.EMPTY_STRING, false)
        _parameterList.add(parameterMetadata)
        return this
    }
    

    useStandardRelationalOperatorParameters(type) {
        _codeExtraInformation.setManipulatedType(type)
        this.addParameter(_parameterFactory.RELATIONAL_OPERATOR, "Sign of the test", StringUtil.getInstance().NULL_STRING, false)
        this.addParameter(((type == _parameterFactory.NUMBER) ? _parameterFactory.EXPRESSION : type), "Value to compare", StringUtil.getInstance().NULL_STRING, false)
        var operatorParamIndex = JR.i32(_parameterList.size() - 2)
        var valueParamIndex = JR.i32(_parameterList.size() - 1)
        if ((_objectInstruction || _behaviorInstruction)) {
            var stringBuilder = StringBuilder.new()
            stringBuilder.append(_sentence)
            stringBuilder.append(GDInstructionMetadata.u_OF_PARAM0_)
            stringBuilder.append(GDInstructionMetadata.u_PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(_commonSeps.UNDERSCORE)
            stringBuilder.append(_commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata.u_PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(_commonSeps.UNDERSCORE)
            _sentence = JR.objectString(stringBuilder)
        } else {
            var stringBuilder = StringBuilder.new()
            stringBuilder.append(_sentence)
            stringBuilder.append(_commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata.u_PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(_commonSeps.UNDERSCORE)
            stringBuilder.append(_commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata.u_PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(_commonSeps.UNDERSCORE)
            _sentence = JR.objectString(stringBuilder)
        }
        return this
    }
    

    setParameterLongDescription(longDescription) {
        if ((_parameterList.size() > 0)) {
            var gdParameterMetadata = _parameterList.get(JR.i32(_parameterList.size() - 1))
            gdParameterMetadata.setLongDescription(longDescription)
        }
        return this
    }
    

    setDefaultValue(defaultValue) {
        if ((_parameterList.size() > 0)) {
            var gdParameterMetadata = _parameterList.get(JR.i32(_parameterList.size() - 1))
            gdParameterMetadata.setDefaultValue(defaultValue)
        }
        return this
    }
    

    setHidden() {
        _hidden = true
        return this
    }
    

    useStandardOperatorParameters(type) {
        _codeExtraInformation.setManipulatedType(type)
        this.addParameter(_parameterFactory.OPERATOR, "Modification's sign", StringUtil.getInstance().NULL_STRING, false)
        this.addParameter(((type == _parameterFactory.NUMBER) ? _parameterFactory.EXPRESSION : type), "Value", StringUtil.getInstance().NULL_STRING, false)
        var operatorParamIndex = JR.i32(_parameterList.size() - 2)
        var valueParamIndex = JR.i32(_parameterList.size() - 1)
        if ((_objectInstruction || _behaviorInstruction)) {
            var stringBuilder = StringBuilder.new()
            stringBuilder.append("Change ")
            stringBuilder.append(_sentence)
            stringBuilder.append(" of _PARAM0_: ")
            stringBuilder.append(GDInstructionMetadata.u_PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(_commonSeps.UNDERSCORE)
            stringBuilder.append(_commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata.u_PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(_commonSeps.UNDERSCORE)
            _sentence = JR.objectString(stringBuilder)
        } else {
            var stringBuilder = StringBuilder.new()
            stringBuilder.append("Change ")
            stringBuilder.append(_sentence)
            stringBuilder.append(": ")
            stringBuilder.append(GDInstructionMetadata.u_PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(_commonSeps.UNDERSCORE)
            stringBuilder.append(_commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata.u_PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(_commonSeps.UNDERSCORE)
            _sentence = JR.objectString(stringBuilder)
        }
        return this
    }
    

    markAsSimple() {
        _usageComplexity = 2
        return this
    }
    

    markAsAdvanced() {
        _usageComplexity = 7
        return this
    }
    

    markAsComplex() {
        _usageComplexity = 9
        return this
    }
}

import "../../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../../java/lang/StringBuilder" for StringBuilder
import "./GDParameterFactory" for GDParameterFactory
import "./GDExtraInformation" for GDExtraInformation
import "./GDParameterMetadata" for GDParameterMetadata

