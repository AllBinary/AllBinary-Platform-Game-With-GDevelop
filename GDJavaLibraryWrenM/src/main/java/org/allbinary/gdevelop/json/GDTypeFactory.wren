/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDTypeFactory is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDTypeFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDTypeFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  STRING { _STRING }
  STRING=(value) { _STRING = value }
  NUMBER { _NUMBER }
  NUMBER=(value) { _NUMBER = value }
  BOOLEAN { _BOOLEAN }
  BOOLEAN=(value) { _BOOLEAN = value }
  STRUCTURE { _STRUCTURE }
  STRUCTURE=(value) { _STRUCTURE = value }
  ARRAY { _ARRAY }
  ARRAY=(value) { _ARRAY = value }

  initZeroes_GDTypeFactory() {
    _STRING = null
    _NUMBER = null
    _BOOLEAN = null
    _STRUCTURE = null
    _ARRAY = null
  }
  initFields_GDTypeFactory() {
        _STRING = "String"
        _NUMBER = "Number"
        _BOOLEAN = "Boolean"
        _STRUCTURE = "Structure"
        _ARRAY = "Array"
  }

  construct new() {
    initZeroes_GDTypeFactory()
    super()
    initFields_GDTypeFactory()
  }
    

    static getInstance() {
        return GDTypeFactory.instance
    }
    

    get(type) {
        if ((JR.compareTo(_STRING, type) == 0)) {
            return _STRING
        } else if ((JR.compareTo(_NUMBER, type) == 0)) {
            return _NUMBER
        } else if ((JR.compareTo(_BOOLEAN, type) == 0)) {
            return _BOOLEAN
        } else if ((JR.compareTo(_STRUCTURE, type) == 0)) {
            return _STRUCTURE
        } else if ((JR.compareTo(_ARRAY, type) == 0)) {
            return _ARRAY
        }
        return StringUtil.getInstance().NULL_STRING
    }
    

    isPrimitive(type) {
        if ((_STRING == type)) {
            return true
        } else if ((_NUMBER == type)) {
            return true
        } else if ((_BOOLEAN == type)) {
            return true
        }
        return false
    }
}

import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil

