/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

import "../../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../../org/allbinary/gdevelop/json/GDObject" for GDObject

class GDTileMapObject is GDObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject" }

  content { _content }
  content=(value) { _content = value }

  initZeroes_GDTileMapObject() {
    _content = null
  }
  initFields_GDTileMapObject() {
        
  }
    
    construct new(type, jsonObject) {
    initZeroes_GDTileMapObject()
        super(type, jsonObject)
        initFields_GDTileMapObject()
        var projectStrings = GDProjectStrings.getInstance()
        var contentJSONObject = jsonObject.getJSONObject(projectStrings.CONTENT)
        _content = GDContent.new(contentJSONObject)
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "./GDContent" for GDContent

