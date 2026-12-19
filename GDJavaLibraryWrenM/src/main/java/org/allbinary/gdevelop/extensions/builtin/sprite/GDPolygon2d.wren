/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDPolygon2d is JObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.sprite.GDPolygon2d" }

  pointList { _pointList }
  pointList=(value) { _pointList = value }

  initZeroes_GDPolygon2d() {
    _pointList = null
  }
  initFields_GDPolygon2d() {
        _pointList = BasicArrayListD.new()
  }
    
    construct new(jsonArray) {
    initZeroes_GDPolygon2d()
        super()
        initFields_GDPolygon2d()
        var pointFactory = PointFactory.getInstance()
        var projectStrings = GDProjectStrings.getInstance()
        var size = JR.length(jsonArray)
        var jsonObject = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            jsonObject = jsonArray.getJSONObject(index)
            _pointList.add(pointFactory.createXY(jsonObject.getInt(projectStrings.X), jsonObject.getInt(projectStrings.Y)))
            }
        }
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

