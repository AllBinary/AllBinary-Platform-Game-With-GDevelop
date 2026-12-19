/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

import "../../../../../allbinary_java" for JObject, JException, JR

class GDEvent is JObject {
  javaClassName { "org.allbinary.gdevelop.json.event.GDEvent" }

    static NULL_GDEVENT {
    if (__NULL_GDEVENT_set == null) {
      __NULL_GDEVENT_set = true
      __NULL_GDEVENT = GDEvent.new(StringUtil.getInstance().NULL_STRING, JSONObject.NULL_JSONOBJECT)
    }
    return __NULL_GDEVENT
  }
  static NULL_GDEVENT=(value) {
    __NULL_GDEVENT_set = true
    __NULL_GDEVENT = value
  }
  type { _type }
  type=(value) { _type = value }

  initZeroes_GDEvent() {
    _type = null
  }
  initFields_GDEvent() {
        
  }
    
    construct new(type, jsonObject) {
    initZeroes_GDEvent()
        super()
        initFields_GDEvent()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _type = type
    }
}

import "../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/json/JSONObject" for JSONObject

