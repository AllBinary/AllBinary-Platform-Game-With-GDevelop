/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDExternalLayout is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDExternalLayout" }

  name { _name }
  name=(value) { _name = value }
  initialInstanceList { _initialInstanceList }
  initialInstanceList=(value) { _initialInstanceList = value }
  associatedLayout { _associatedLayout }
  associatedLayout=(value) { _associatedLayout = value }

  initZeroes_GDExternalLayout() {
    _name = null
    _initialInstanceList = null
    _associatedLayout = null
  }
  initFields_GDExternalLayout() {
        
        _initialInstanceList = BasicArrayListD.new()
        
  }
    
    construct new(jsonObject) {
    initZeroes_GDExternalLayout()
        super()
        initFields_GDExternalLayout()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _name = jsonObject.getString(gdProjectStrings.NAME)
        var initialInstancesJSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES)
        var size = JR.length(initialInstancesJSONArray)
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
            nextJSONObject = initialInstancesJSONArray.getJSONObject(index)
            _initialInstanceList.add(GDInitialInstance.new(nextJSONObject))
            }
        }
        _associatedLayout = jsonObject.getString(gdProjectStrings.ASSOCIATED_LAYOUT)
    }
}

import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDProjectStrings" for GDProjectStrings
import "./GDInitialInstance" for GDInitialInstance

