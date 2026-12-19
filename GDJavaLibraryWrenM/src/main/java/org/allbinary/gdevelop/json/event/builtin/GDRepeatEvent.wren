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

class GDRepeatEvent is GDStandardEvent {
  javaClassName { "org.allbinary.gdevelop.json.event.builtin.GDRepeatEvent" }

  repeatNumberExpression { _repeatNumberExpression }
  repeatNumberExpression=(value) { _repeatNumberExpression = value }
  repeatNumberExpressionSelected { _repeatNumberExpressionSelected }
  repeatNumberExpressionSelected=(value) { _repeatNumberExpressionSelected = value }

  initZeroes_GDRepeatEvent() {
    _repeatNumberExpression = null
    _repeatNumberExpressionSelected = false
  }
  initFields_GDRepeatEvent() {
        
        _repeatNumberExpressionSelected = false
  }
    
    construct new(type, jsonObject) {
    initZeroes_GDRepeatEvent()
        super(type, jsonObject)
        initFields_GDRepeatEvent()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _repeatNumberExpression = GDExpression.new(jsonObject.getString(gdProjectStrings.REPEAT_EXPRESSION))
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/gdevelop/json/event/GDExpression" for GDExpression

