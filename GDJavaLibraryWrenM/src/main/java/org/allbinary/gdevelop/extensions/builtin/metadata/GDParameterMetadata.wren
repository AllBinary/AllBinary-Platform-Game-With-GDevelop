/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDParameterMetadata is JObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata" }

  type { _type }
  type=(value) { _type = value }
  supplementaryInformation { _supplementaryInformation }
  supplementaryInformation=(value) { _supplementaryInformation = value }
  optional { _optional }
  optional=(value) { _optional = value }
  description { _description }
  description=(value) { _description = value }
  codeOnly { _codeOnly }
  codeOnly=(value) { _codeOnly = value }
  longDescription { _longDescription }
  longDescription=(value) { _longDescription = value }
  defaultValue { _defaultValue }
  defaultValue=(value) { _defaultValue = value }
  name { _name }
  name=(value) { _name = value }

  initZeroes_GDParameterMetadata() {
    _type = null
    _supplementaryInformation = null
    _optional = false
    _description = null
    _codeOnly = false
    _longDescription = null
    _defaultValue = null
    _name = null
  }
  initFields_GDParameterMetadata() {
        
        
        
        
        
        _longDescription = StringUtil.getInstance().EMPTY_STRING
        _defaultValue = StringUtil.getInstance().EMPTY_STRING
        _name = StringUtil.getInstance().EMPTY_STRING
  }
    
    construct new(type, supplementaryInformation, optional, description, codeOnly) {
    initZeroes_GDParameterMetadata()
        super()
        initFields_GDParameterMetadata()
        _type = type
        _supplementaryInformation = supplementaryInformation
        _optional = optional
        _description = description
        _codeOnly = codeOnly
    }
    

    setLongDescription(longDescription) {
        _longDescription = longDescription
        return this
    }
    

    setDefaultValue(defaultValue) {
        _defaultValue = defaultValue
        return this
    }
}

import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil

