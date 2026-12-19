/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

import "../../../../../../allbinary_java" for JObject, JException, JR
import "./GDStandardEvent" for GDStandardEvent

class GDForEachEvent is GDStandardEvent {
  javaClassName { "org.allbinary.gdevelop.json.event.builtin.GDForEachEvent" }

  objectsToPickExpression { _objectsToPickExpression }
  objectsToPickExpression=(value) { _objectsToPickExpression = value }
  objectsToPickSelected { _objectsToPickSelected }
  objectsToPickSelected=(value) { _objectsToPickSelected = value }

  initZeroes_GDForEachEvent() {
    _objectsToPickExpression = null
    _objectsToPickSelected = false
  }
  initFields_GDForEachEvent() {
        
        
  }
    
    construct new(type, jsonObject) {
    initZeroes_GDForEachEvent()
        super(type, jsonObject)
        initFields_GDForEachEvent()
        _objectsToPickExpression = GDExpression.new(StringUtil.getInstance().EMPTY_STRING)
        _objectsToPickSelected = false
    }
}

import "../../../../../../org/allbinary/gdevelop/json/event/GDExpression" for GDExpression
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil

