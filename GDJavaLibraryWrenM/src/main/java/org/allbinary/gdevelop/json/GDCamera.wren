/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDCamera is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDCamera" }

  defaultSize { _defaultSize }
  defaultSize=(value) { _defaultSize = value }
  defaultViewport { _defaultViewport }
  defaultViewport=(value) { _defaultViewport = value }
  x1 { _x1 }
  x1=(value) { _x1 = value }
  y1 { _y1 }
  y1=(value) { _y1 = value }
  x2 { _x2 }
  x2=(value) { _x2 = value }
  y2 { _y2 }
  y2=(value) { _y2 = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }

  initZeroes_GDCamera() {
    _defaultSize = false
    _defaultViewport = false
    _x1 = 0.0
    _y1 = 0.0
    _x2 = 0.0
    _y2 = 0.0
    _width = 0.0
    _height = 0.0
  }
  initFields_GDCamera() {
        
        
        
        
        
        
        
        
  }
    
    construct new(jsonObject) {
    initZeroes_GDCamera()
        super()
        initFields_GDCamera()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _defaultSize = jsonObject.getBoolean(gdProjectStrings.DEFAULT_SIZE)
        _defaultViewport = jsonObject.getBoolean(gdProjectStrings.DEFAULT_VIEWPORT)
        _width = jsonObject.getDouble(gdProjectStrings.WIDTH)
        _height = jsonObject.getDouble(gdProjectStrings.HEIGHT)
        _x1 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_LEFT)
        _y1 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_TOP)
        _x2 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_RIGHT)
        _y2 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_BOTTOM)
    }
}

import "./GDProjectStrings" for GDProjectStrings

