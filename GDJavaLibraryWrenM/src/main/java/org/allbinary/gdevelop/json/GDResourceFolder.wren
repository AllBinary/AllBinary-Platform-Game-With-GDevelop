/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDResourceFolder is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDResourceFolder" }

    static RESOURCES { "Resources: " }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  name { _name }
  name=(value) { _name = value }
  resourceList { _resourceList }
  resourceList=(value) { _resourceList = value }

  initZeroes_GDResourceFolder() {
    _logUtil = null
    _name = null
    _resourceList = null
  }
  initFields_GDResourceFolder() {
        _logUtil = LogUtil.getInstance()
        
        _resourceList = BasicArrayListD.new()
  }
    
    construct new(jsonObject) {
    initZeroes_GDResourceFolder()
        super()
        initFields_GDResourceFolder()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _name = jsonObject.getString(gdProjectStrings.NAME)
        var jsonArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES)
        var size = JR.length(jsonArray)
        var nextJSONObject = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            nextJSONObject = jsonArray.getJSONObject(index)
            _resourceList.add(nextJSONObject.getString(gdProjectStrings.NAME))
            }
        }
        var commonStrings = CommonStrings.getInstance()
        _logUtil.putF((GDResourceFolder.RESOURCES + _resourceList.size()), this, commonStrings.CONSTRUCTOR)
    }
}

import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDProjectStrings" for GDProjectStrings

