/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

import "../../../../../allbinary_java" for JObject, JException, JR
import "./GDResource" for GDResource

class GDImageResource is GDResource {
  javaClassName { "org.allbinary.gdevelop.json.resource.GDImageResource" }

  smooth { _smooth }
  smooth=(value) { _smooth = value }

  initZeroes_GDImageResource() {
    _smooth = false
  }
  initFields_GDImageResource() {
        
  }
    
    construct new(kind, jsonObject) {
    initZeroes_GDImageResource()
        super(kind, jsonObject)
        initFields_GDImageResource()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _smooth = jsonObject.optBoolean(gdProjectStrings.SMOOTHED, false)
    }
}

import "../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings

