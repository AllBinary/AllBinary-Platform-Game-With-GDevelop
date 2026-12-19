/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.project

import "../../../../allbinary_java" for JObject, JException, JR

class GDProjectBehaviorsSharedData is JObject {
  javaClassName { "org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData" }

    static NULL_GDBEHAVIORSHAREDDATA {
    if (__NULL_GDBEHAVIORSHAREDDATA_set == null) {
      __NULL_GDBEHAVIORSHAREDDATA_set = true
      __NULL_GDBEHAVIORSHAREDDATA = GDProjectBehaviorsSharedData.new(StringUtil.getInstance().NULL_STRING)
    }
    return __NULL_GDBEHAVIORSHAREDDATA
  }
  static NULL_GDBEHAVIORSHAREDDATA=(value) {
    __NULL_GDBEHAVIORSHAREDDATA_set = true
    __NULL_GDBEHAVIORSHAREDDATA = value
  }
  type { _type }
  type=(value) { _type = value }

  initZeroes_GDProjectBehaviorsSharedData() {
    _type = null
  }
  initFields_GDProjectBehaviorsSharedData() {
        
  }
    
    construct new(type) {
    initZeroes_GDProjectBehaviorsSharedData()
        super()
        initFields_GDProjectBehaviorsSharedData()
        _type = type
    }
}

import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil

