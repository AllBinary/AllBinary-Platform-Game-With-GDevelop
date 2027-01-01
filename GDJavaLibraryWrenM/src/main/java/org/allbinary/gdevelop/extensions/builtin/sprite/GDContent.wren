/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDContent is JObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent" }

  tilemapJsonFile { _tilemapJsonFile }
  tilemapJsonFile=(value) { _tilemapJsonFile = value }
  tilesetJsonFile { _tilesetJsonFile }
  tilesetJsonFile=(value) { _tilesetJsonFile = value }
  tilemapAtlasImage { _tilemapAtlasImage }
  tilemapAtlasImage=(value) { _tilemapAtlasImage = value }
  displayMode { _displayMode }
  displayMode=(value) { _displayMode = value }
  layerIndex { _layerIndex }
  layerIndex=(value) { _layerIndex = value }
  levelIndex { _levelIndex }
  levelIndex=(value) { _levelIndex = value }
  animationSpeedScale { _animationSpeedScale }
  animationSpeedScale=(value) { _animationSpeedScale = value }
  animationFps { _animationFps }
  animationFps=(value) { _animationFps = value }
  directionList { _directionList }
  directionList=(value) { _directionList = value }

  initZeroes_GDContent() {
    _tilemapJsonFile = null
    _tilesetJsonFile = null
    _tilemapAtlasImage = null
    _displayMode = null
    _layerIndex = 0
    _levelIndex = 0
    _animationSpeedScale = null
    _animationFps = null
    _directionList = null
  }
  initFields_GDContent() {
        
        
        
        
        
        
        
        
        _directionList = BasicArrayListD.new()
  }
    
    construct new(jsonObject) {
    initZeroes_GDContent()
        super()
        initFields_GDContent()
        var projectStrings = GDProjectStrings.getInstance()
        _tilemapJsonFile = jsonObject.getString(projectStrings.TILEMAP_JSON_FILE)
        _tilesetJsonFile = jsonObject.getString(projectStrings.TILESET_JSON_FILE)
        _tilemapAtlasImage = jsonObject.getString(projectStrings.TILEMAP_ATLAS_IMAGE)
        _displayMode = jsonObject.getString(projectStrings.DISPLAY_MODE)
        _layerIndex = jsonObject.getInt(projectStrings.LAYER_INDEX)
        var levelIndex = 0
        if (jsonObject.has(projectStrings.LEVEL_INDEX)) {
            levelIndex = jsonObject.getInt(projectStrings.LEVEL_INDEX)
        }
        _levelIndex = levelIndex
        _animationSpeedScale = jsonObject.getDouble(projectStrings.ANIMATION_SPEED_SCALE)
        _animationFps = jsonObject.getDouble(projectStrings.ANIMATION_FPS)
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

