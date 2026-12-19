/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDExtraInformation is JObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.metadata.GDExtraInformation" }

  type { _type }
  type=(value) { _type = value }

  initZeroes_GDExtraInformation() {
    _type = null
  }
  initFields_GDExtraInformation() {
        _type = StringUtil.getInstance().NULL_STRING
  }

  construct new() {
    initZeroes_GDExtraInformation()
    super()
    initFields_GDExtraInformation()
  }
    

    setManipulatedType(type) {
        _type = type
    }
}

import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil

