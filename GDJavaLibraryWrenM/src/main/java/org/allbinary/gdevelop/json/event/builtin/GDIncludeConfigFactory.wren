/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDIncludeConfigFactory is JObject {
  javaClassName { "org.allbinary.gdevelop.json.event.builtin.GDIncludeConfigFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDIncludeConfigFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  INCLUDE_ALL { _INCLUDE_ALL }
  INCLUDE_ALL=(value) { _INCLUDE_ALL = value }
  INCLUDE_EVENTS_GROUP { _INCLUDE_EVENTS_GROUP }
  INCLUDE_EVENTS_GROUP=(value) { _INCLUDE_EVENTS_GROUP = value }

  initZeroes_GDIncludeConfigFactory() {
    _INCLUDE_ALL = 0
    _INCLUDE_EVENTS_GROUP = 0
  }
  initFields_GDIncludeConfigFactory() {
        _INCLUDE_ALL = 0
        _INCLUDE_EVENTS_GROUP = 1
  }

  construct new() {
    initZeroes_GDIncludeConfigFactory()
    super()
    initFields_GDIncludeConfigFactory()
  }
    

    static getInstance() {
        return GDIncludeConfigFactory.instance
    }
}


