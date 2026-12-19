/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.map

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class GDTiledLayerFactory is JObject {
  javaClassName { "org.allbinary.game.map.GDTiledLayerFactory" }

  tileLayer { _tileLayer }
  tileLayer=(value) { _tileLayer = value }
  map { _map }
  map=(value) { _map = value }
  tileSetImage { _tileSetImage }
  tileSetImage=(value) { _tileSetImage = value }
  debugColor { _debugColor }
  debugColor=(value) { _debugColor = value }
  useAsMiniAllBinaryTiledLayerLateInit { _useAsMiniAllBinaryTiledLayerLateInit }
  useAsMiniAllBinaryTiledLayerLateInit=(value) { _useAsMiniAllBinaryTiledLayerLateInit = value }

  initZeroes_GDTiledLayerFactory() {
    _tileLayer = null
    _map = null
    _tileSetImage = null
    _debugColor = null
    _useAsMiniAllBinaryTiledLayerLateInit = null
  }
  initFields_GDTiledLayerFactory() {
        
        
        
        
        
  }
    
    construct new(tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, debugColor) {
    initZeroes_GDTiledLayerFactory()
        super()
        initFields_GDTiledLayerFactory()
        _tileLayer = tileLayer
        _map = map
        _tileSetImage = tileSetImage
        _debugColor = debugColor
    }
    

    getInstance(raceTrackInfo, raceTrackData) {
        _useAsMiniAllBinaryTiledLayerLateInit = PlacementAllBinaryJ2METiledLayer.new(SmallIntegerSingletonFactory.getInstance().getAt(-1), TiledLayer.new(_map.getWidth(), _map.getHeight(), _tileSetImage, JR.i32((_map.getTileWidth())), JR.i32((_map.getTileHeight()))), _tileLayer.getMapArray(), JR.intValue(_debugColor))
        return _useAsMiniAllBinaryTiledLayerLateInit
    }
    

    getMiniInstance(raceTrackData) {
        return _useAsMiniAllBinaryTiledLayerLateInit
    }
}

import "../../../../javax/microedition/lcdui/game/TiledLayer" for TiledLayer
import "../../../../org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer" for PlacementAllBinaryJ2METiledLayer
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory

