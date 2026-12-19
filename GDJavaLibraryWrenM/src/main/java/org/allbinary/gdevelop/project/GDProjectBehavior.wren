/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.project

import "../../../../allbinary_java" for JObject, JException, JR

class GDProjectBehavior is JObject {
  javaClassName { "org.allbinary.gdevelop.project.GDProjectBehavior" }

    static NULL_GDBEHAVIOR {
    if (__NULL_GDBEHAVIOR_set == null) {
      __NULL_GDBEHAVIOR_set = true
      __NULL_GDBEHAVIOR = GDProjectBehavior.new(StringUtil.getInstance().NULL_STRING)
    }
    return __NULL_GDBEHAVIOR
  }
  static NULL_GDBEHAVIOR=(value) {
    __NULL_GDBEHAVIOR_set = true
    __NULL_GDBEHAVIOR = value
  }
  type { _type }
  type=(value) { _type = value }

  initZeroes_GDProjectBehavior() {
    _type = null
  }
  initFields_GDProjectBehavior() {
        
  }
    
    construct new(type) {
    initZeroes_GDProjectBehavior()
        super()
        initFields_GDProjectBehavior()
        _type = type
    }
}

import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil

