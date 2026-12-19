/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDPoint is JObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  name { _name }
  name=(value) { _name = value }
  automatic { _automatic }
  automatic=(value) { _automatic = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }

  initZeroes_GDPoint() {
    _logUtil = null
    _name = null
    _automatic = false
    _x = 0
    _y = 0
  }
  initFields_GDPoint() {
        _logUtil = LogUtil.getInstance()
        
        
        
        
  }
    
    construct new(jsonObject) {
    initZeroes_GDPoint()
        super()
        initFields_GDPoint()
        var projectStrings = GDProjectStrings.getInstance()
        _name = jsonObject.getString(projectStrings.NAME)
        var automatic = false
        if (jsonObject.has(projectStrings.AUTOMATIC)) {
            automatic = jsonObject.getBoolean(projectStrings.AUTOMATIC)
        }
        _automatic = automatic
        _x = jsonObject.getInt(projectStrings.X)
        _y = jsonObject.getInt(projectStrings.Y)
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil

