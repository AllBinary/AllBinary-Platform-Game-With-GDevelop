/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDSprite is JObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.sprite.GDSprite" }

  hasCustomCollisionMask { _hasCustomCollisionMask }
  hasCustomCollisionMask=(value) { _hasCustomCollisionMask = value }
  imageAsString { _imageAsString }
  imageAsString=(value) { _imageAsString = value }
  pointList { _pointList }
  pointList=(value) { _pointList = value }
  originPoint { _originPoint }
  originPoint=(value) { _originPoint = value }
  centerPoint { _centerPoint }
  centerPoint=(value) { _centerPoint = value }
  polygon2dList { _polygon2dList }
  polygon2dList=(value) { _polygon2dList = value }

  initZeroes_GDSprite() {
    _hasCustomCollisionMask = false
    _imageAsString = null
    _pointList = null
    _originPoint = null
    _centerPoint = null
    _polygon2dList = null
  }
  initFields_GDSprite() {
        
        
        _pointList = BasicArrayListD.new()
        
        
        _polygon2dList = BasicArrayListD.new()
  }
    
    construct new(jsonObject) {
    initZeroes_GDSprite()
        super()
        initFields_GDSprite()
        var projectStrings = GDProjectStrings.getInstance()
        _hasCustomCollisionMask = jsonObject.getBoolean(projectStrings.HAS_CUSTOM_COLLISION_MASK)
        _imageAsString = jsonObject.getString(projectStrings.IMAGE)
        var jsonArray = jsonObject.getJSONArray(projectStrings.POINTS)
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
            _pointList.add(GDPoint.new(jsonArray.getJSONObject(index)))
            }
        }
        _originPoint = GDPoint.new(jsonObject.getJSONObject(projectStrings.ORIGIN_POINTS))
        _centerPoint = GDPoint.new(jsonObject.getJSONObject(projectStrings.CENTER_POINTS))
        var polygon2dJSONArray = jsonObject.getJSONArray(projectStrings.CUSTOM_COLLISION_MASK)
        var size2 = JR.length(polygon2dJSONArray)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size2))) break
            _polygon2dList.add(GDPolygon2d.new(polygon2dJSONArray.getJSONArray(index)))
            }
        }
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDPoint" for GDPoint
import "./GDPolygon2d" for GDPolygon2d

