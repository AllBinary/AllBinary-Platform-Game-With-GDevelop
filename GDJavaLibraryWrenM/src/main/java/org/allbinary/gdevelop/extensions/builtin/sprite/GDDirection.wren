/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDDirection is JObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.sprite.GDDirection" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  looping { _looping }
  looping=(value) { _looping = value }
  timeBetweenFrames { _timeBetweenFrames }
  timeBetweenFrames=(value) { _timeBetweenFrames = value }
  spriteList { _spriteList }
  spriteList=(value) { _spriteList = value }

  initZeroes_GDDirection() {
    _logUtil = null
    _looping = false
    _timeBetweenFrames = 0
    _spriteList = null
  }
  initFields_GDDirection() {
        _logUtil = LogUtil.getInstance()
        
        
        _spriteList = BasicArrayListD.new()
  }
    
    construct new(jsonObject) {
    initZeroes_GDDirection()
        super()
        initFields_GDDirection()
        var projectStrings = GDProjectStrings.getInstance()
        _looping = jsonObject.getBoolean(projectStrings.LOOPING)
        _timeBetweenFrames = jsonObject.getInt(projectStrings.TIME_BETWEEN_FRAMES)
        var jsonArray = jsonObject.getJSONArray(projectStrings.SPRITES)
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
            _spriteList.add(GDSprite.new(jsonArray.getJSONObject(index)))
            }
        }
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDSprite" for GDSprite

