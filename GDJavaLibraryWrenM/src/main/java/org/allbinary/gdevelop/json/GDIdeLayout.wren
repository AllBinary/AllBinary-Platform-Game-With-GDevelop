/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDIdeLayout is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDIdeLayout" }

  editorSettings { _editorSettings }
  editorSettings=(value) { _editorSettings = value }
  objectsGroups { _objectsGroups }
  objectsGroups=(value) { _objectsGroups = value }

  initZeroes_GDIdeLayout() {
    _editorSettings = null
    _objectsGroups = null
  }
  initFields_GDIdeLayout() {
        
        
  }
    
    construct new(jsonObject) {
    initZeroes_GDIdeLayout()
        super()
        initFields_GDIdeLayout()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _editorSettings = GDEditorSettings.new(jsonObject.getJSONObject(gdProjectStrings.EDITOR_SETTINGS))
        _objectsGroups = jsonObject.getJSONArray(gdProjectStrings.OBJECT_GROUPS)
    }
}

import "./GDEditorSettings" for GDEditorSettings
import "./GDProjectStrings" for GDProjectStrings

