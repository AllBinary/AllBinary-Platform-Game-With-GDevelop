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

class GDJsonResource is GDResource {
  javaClassName { "org.allbinary.gdevelop.json.resource.GDJsonResource" }

  disablePreload { _disablePreload }
  disablePreload=(value) { _disablePreload = value }

  initZeroes_GDJsonResource() {
    _disablePreload = false
  }
  initFields_GDJsonResource() {
        
  }
    
    construct new(kind, jsonObject) {
    initZeroes_GDJsonResource()
        super(kind, jsonObject)
        initFields_GDJsonResource()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _disablePreload = jsonObject.getBoolean(gdProjectStrings.DISABLE_PRELOAD)
    }
}

import "../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings

