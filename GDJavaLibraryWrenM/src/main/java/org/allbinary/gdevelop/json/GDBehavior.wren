/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDBehavior is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDBehavior" }

  name { _name }
  name=(value) { _name = value }
  type { _type }
  type=(value) { _type = value }
  jsonObject { _jsonObject }
  jsonObject=(value) { _jsonObject = value }

  initZeroes_GDBehavior() {
    _name = null
    _type = null
    _jsonObject = null
  }
  initFields_GDBehavior() {
        
        
        
  }
    
    construct new(jsonObject) {
    initZeroes_GDBehavior()
        super()
        initFields_GDBehavior()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _type = jsonObject.getString(gdProjectStrings.TYPE)
        _name = jsonObject.getString(gdProjectStrings.NAME)
        _jsonObject = jsonObject
    }
}

import "./GDProjectStrings" for GDProjectStrings

