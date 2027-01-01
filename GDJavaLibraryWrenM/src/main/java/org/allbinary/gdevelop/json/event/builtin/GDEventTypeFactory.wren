/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDEventTypeFactory is JObject {
  javaClassName { "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDEventTypeFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  COMMENT { _COMMENT }
  COMMENT=(value) { _COMMENT = value }
  FOR_EACH { _FOR_EACH }
  FOR_EACH=(value) { _FOR_EACH = value }
  FOR_EACH_CHILD { _FOR_EACH_CHILD }
  FOR_EACH_CHILD=(value) { _FOR_EACH_CHILD = value }
  GROUP { _GROUP }
  GROUP=(value) { _GROUP = value }
  LINK { _LINK }
  LINK=(value) { _LINK = value }
  REPEAT { _REPEAT }
  REPEAT=(value) { _REPEAT = value }
  STANDARD { _STANDARD }
  STANDARD=(value) { _STANDARD = value }
  WHILE { _WHILE }
  WHILE=(value) { _WHILE = value }

  initZeroes_GDEventTypeFactory() {
    _COMMENT = null
    _FOR_EACH = null
    _FOR_EACH_CHILD = null
    _GROUP = null
    _LINK = null
    _REPEAT = null
    _STANDARD = null
    _WHILE = null
  }
  initFields_GDEventTypeFactory() {
        _COMMENT = "BuiltinCommonInstructions::Comment"
        _FOR_EACH = "BuiltinCommonInstructions::ForEach"
        _FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild"
        _GROUP = "BuiltinCommonInstructions::Group"
        _LINK = "BuiltinCommonInstructions::Link"
        _REPEAT = "BuiltinCommonInstructions::Repeat"
        _STANDARD = "BuiltinCommonInstructions::Standard"
        _WHILE = "BuiltinCommonInstructions::While"
  }

  construct new() {
    initZeroes_GDEventTypeFactory()
    super()
    initFields_GDEventTypeFactory()
  }
    

    static getInstance() {
        return GDEventTypeFactory.instance
    }
    

    get(type) {
        if ((JR.compareTo(type, _COMMENT) == 0)) {
            return _COMMENT
        } else if ((JR.compareTo(type, _FOR_EACH) == 0)) {
            return _FOR_EACH
        } else if ((JR.objectEquals(_FOR_EACH_CHILD, type) || JR.objectEquals("BuiltinCommonInstructions::ForEachChildVariable", type))) {
            return _FOR_EACH_CHILD
        } else if ((JR.compareTo(type, _GROUP) == 0)) {
            return _GROUP
        } else if ((JR.compareTo(type, _LINK) == 0)) {
            return _LINK
        } else if ((JR.compareTo(type, _REPEAT) == 0)) {
            return _REPEAT
        } else if ((JR.compareTo(type, _STANDARD) == 0)) {
            return _STANDARD
        } else if ((JR.compareTo(type, _WHILE) == 0)) {
            return _WHILE
        }
        return StringUtil.getInstance().NULL_STRING
    }
}

import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil

