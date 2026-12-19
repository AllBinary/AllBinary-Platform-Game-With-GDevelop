/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

import "../../../../../allbinary_java" for JObject, JException, JR

class GDResource is JObject {
  javaClassName { "org.allbinary.gdevelop.json.resource.GDResource" }

  kind { _kind }
  kind=(value) { _kind = value }
  name { _name }
  name=(value) { _name = value }
  metadata { _metadata }
  metadata=(value) { _metadata = value }
  originName { _originName }
  originName=(value) { _originName = value }
  originIdentifier { _originIdentifier }
  originIdentifier=(value) { _originIdentifier = value }
  userAdded { _userAdded }
  userAdded=(value) { _userAdded = value }
  fileAsString { _fileAsString }
  fileAsString=(value) { _fileAsString = value }

  initZeroes_GDResource() {
    _kind = null
    _name = null
    _metadata = null
    _originName = null
    _originIdentifier = null
    _userAdded = false
    _fileAsString = null
  }
  initFields_GDResource() {
        
        
        
        
        
        
        
  }
    
    construct new(kind, jsonObject) {
    initZeroes_GDResource()
        super()
        initFields_GDResource()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _kind = kind
        _name = jsonObject.getString(gdProjectStrings.NAME)
        _metadata = jsonObject.getString(gdProjectStrings.METADATA)
        _userAdded = jsonObject.getBoolean(gdProjectStrings.USER_ADDED)
        if (jsonObject.has(gdProjectStrings.ORIGIN)) {
            var originJSONObject = jsonObject.getJSONObject(gdProjectStrings.ORIGIN)
            _originName = originJSONObject.getString(gdProjectStrings.NAME)
            _originIdentifier = originJSONObject.getString(gdProjectStrings.IDENTIFIER)
        } else {
            _originName = StringUtil.getInstance().NULL_STRING
            _originIdentifier = StringUtil.getInstance().NULL_STRING
        }
        _fileAsString = jsonObject.getString(gdProjectStrings.FILE)
    }
}

import "../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil

