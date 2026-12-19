/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDExpressionMetadata is JObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata" }

  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  parameterFactory { _parameterFactory }
  parameterFactory=(value) { _parameterFactory = value }
  returnType { _returnType }
  returnType=(value) { _returnType = value }
  fullname { _fullname }
  fullname=(value) { _fullname = value }
  description { _description }
  description=(value) { _description = value }
  group { _group }
  group=(value) { _group = value }
  smallIconFilename { _smallIconFilename }
  smallIconFilename=(value) { _smallIconFilename = value }
  extensionNamespace { _extensionNamespace }
  extensionNamespace=(value) { _extensionNamespace = value }
  isPrivate { _isPrivate }
  isPrivate=(value) { _isPrivate = value }
  parameterMetadataList { _parameterMetadataList }
  parameterMetadataList=(value) { _parameterMetadataList = value }
  shown { _shown }
  shown=(value) { _shown = value }
  helpPath { _helpPath }
  helpPath=(value) { _helpPath = value }

  initZeroes_GDExpressionMetadata() {
    _stringUtil = null
    _parameterFactory = null
    _returnType = null
    _fullname = null
    _description = null
    _group = null
    _smallIconFilename = null
    _extensionNamespace = null
    _isPrivate = false
    _parameterMetadataList = null
    _shown = false
    _helpPath = null
  }
  initFields_GDExpressionMetadata() {
        _stringUtil = StringUtil.getInstance()
        _parameterFactory = GDParameterFactory.getInstance()
        
        
        
        
        
        
        
        _parameterMetadataList = BasicArrayListD.new()
        
        _helpPath = StringUtil.getInstance().EMPTY_STRING
  }
    
    construct new(returnType, extensionNamespace, name, fullname, description, group, smallicon) {
    initZeroes_GDExpressionMetadata()
        super()
        initFields_GDExpressionMetadata()
        _returnType = returnType
        _extensionNamespace = extensionNamespace
        _fullname = fullname
        _description = description
        _group = group
        _shown = true
        _smallIconFilename = smallicon
        _isPrivate = false
    }
    

    addParameter(type, description, optionalObjectType, parameterIsOptional) {
        var supplementaryInformation = (((_parameterFactory.isObject(type) || _parameterFactory.isBehavior(type))) ? ((optionalObjectType.isEmpty ? _stringUtil.EMPTY_STRING : JR.str(_extensionNamespace) + JR.str(optionalObjectType))) : optionalObjectType)
        var parameterMetadata = GDParameterMetadata.new(type, supplementaryInformation, parameterIsOptional, description, false)
        _parameterMetadataList.add(parameterMetadata)
        return this
    }
    

    addCodeOnlyParameter(type, supplementaryInformation) {
        var parameterMetadata = GDParameterMetadata.new(type, supplementaryInformation, false, _stringUtil.EMPTY_STRING, true)
        _parameterMetadataList.add(parameterMetadata)
        return this
    }
    

    setHidden() {
        _shown = false
        return this
    }
}

import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDParameterFactory" for GDParameterFactory
import "./GDParameterMetadata" for GDParameterMetadata

