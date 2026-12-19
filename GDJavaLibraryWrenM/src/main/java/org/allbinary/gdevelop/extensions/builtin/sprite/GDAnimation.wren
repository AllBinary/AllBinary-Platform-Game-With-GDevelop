/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDAnimation is JObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.sprite.GDAnimation" }

  name { _name }
  name=(value) { _name = value }
  useMultipleDirections { _useMultipleDirections }
  useMultipleDirections=(value) { _useMultipleDirections = value }
  directionList { _directionList }
  directionList=(value) { _directionList = value }

  initZeroes_GDAnimation() {
    _name = null
    _useMultipleDirections = false
    _directionList = null
  }
  initFields_GDAnimation() {
        
        
        _directionList = BasicArrayListD.new()
  }
    
    construct new(jsonObject) {
    initZeroes_GDAnimation()
        super()
        initFields_GDAnimation()
        var projectStrings = GDProjectStrings.getInstance()
        _name = jsonObject.getString(projectStrings.NAME)
        _useMultipleDirections = jsonObject.getBoolean(projectStrings.USE_MULTIPLE_DIRECTIONS)
        var jsonArray = jsonObject.getJSONArray(projectStrings.DIRECTIONS)
        var size = JR.length(jsonArray)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            _directionList.add(GDDirection.new(jsonArray.getJSONObject(index)))
            }
        }
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDDirection" for GDDirection

