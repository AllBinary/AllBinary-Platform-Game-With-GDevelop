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

class GDSpriteObject is GDObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject" }

  animationList { _animationList }
  animationList=(value) { _animationList = value }

  initZeroes_GDSpriteObject() {
    _animationList = null
  }
  initFields_GDSpriteObject() {
        _animationList = BasicArrayListD.new()
  }
    
    construct new(type, jsonObject) {
    initZeroes_GDSpriteObject()
        super(type, jsonObject)
        initFields_GDSpriteObject()
        var projectStrings = GDProjectStrings.getInstance()
        var jsonArray = jsonObject.getJSONArray(projectStrings.ANIMATIONS)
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
            _animationList.add(GDAnimation.new(jsonArray.getJSONObject(index)))
            }
        }
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDAnimation" for GDAnimation

