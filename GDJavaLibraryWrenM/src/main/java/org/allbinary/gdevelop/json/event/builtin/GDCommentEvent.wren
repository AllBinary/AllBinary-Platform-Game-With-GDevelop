/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

import "../../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../../org/allbinary/gdevelop/json/event/GDEvent" for GDEvent

class GDCommentEvent is GDEvent {
  javaClassName { "org.allbinary.gdevelop.json.event.builtin.GDCommentEvent" }

  r { _r }
  r=(value) { _r = value }
  g { _g }
  g=(value) { _g = value }
  b { _b }
  b=(value) { _b = value }
  textR { _textR }
  textR=(value) { _textR = value }
  textG { _textG }
  textG=(value) { _textG = value }
  textB { _textB }
  textB=(value) { _textB = value }
  comment1 { _comment1 }
  comment1=(value) { _comment1 = value }
  comment2 { _comment2 }
  comment2=(value) { _comment2 = value }

  initZeroes_GDCommentEvent() {
    _r = 0
    _g = 0
    _b = 0
    _textR = 0
    _textG = 0
    _textB = 0
    _comment1 = null
    _comment2 = null
  }
  initFields_GDCommentEvent() {
        
        
        
        
        
        
        
        
  }
    
    construct new(type, jsonObject) {
    initZeroes_GDCommentEvent()
        super(type, jsonObject)
        initFields_GDCommentEvent()
        var gdProjectStrings = GDProjectStrings.getInstance()
        var colorJSONObject = jsonObject.getJSONObject(gdProjectStrings.COLOR)
        _r = colorJSONObject.getInt(gdProjectStrings.R)
        _g = colorJSONObject.getInt(gdProjectStrings.G)
        _b = colorJSONObject.getInt(gdProjectStrings.B)
        _textR = colorJSONObject.getInt(gdProjectStrings.TEXT_R)
        _textG = colorJSONObject.getInt(gdProjectStrings.TEXT_G)
        _textB = colorJSONObject.getInt(gdProjectStrings.TEXT_B)
        _comment1 = jsonObject.getString(gdProjectStrings.COMMENT)
        if (jsonObject.has(gdProjectStrings.COMMENT2)) {
            _comment2 = jsonObject.getString(gdProjectStrings.COMMENT2)
        } else {
            _comment2 = StringUtil.getInstance().NULL_STRING
        }
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil

