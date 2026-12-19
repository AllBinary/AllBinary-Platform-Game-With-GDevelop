/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR
import "./AllBinaryJ2METiledLayer" for AllBinaryJ2METiledLayer

class PlacementAllBinaryJ2METiledLayer is AllBinaryJ2METiledLayer {
  javaClassName { "org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer" }

  colorArray { _colorArray }
  colorArray=(value) { _colorArray = value }

  initZeroes_PlacementAllBinaryJ2METiledLayer() {
    _colorArray = null
  }
  initFields_PlacementAllBinaryJ2METiledLayer() {
        _colorArray = [JR.intValue(BasicColorFactory.getInstance().RED), JR.intValue(BasicColorFactory.getInstance().GREEN), JR.intValue(BasicColorFactory.getInstance().YELLOW), JR.intValue(BasicColorFactory.getInstance().BLUE)]
  }
    
    construct new(dataId, tiledLayer, i_Map2DArray, debugColor) {
    initZeroes_PlacementAllBinaryJ2METiledLayer()
        super(dataId, tiledLayer, i_Map2DArray, debugColor)
        initFields_PlacementAllBinaryJ2METiledLayer()
    }
    

    setPosition(x, y, z) {
        super.setPosition(x, y, z)
    }
    

    paint(graphics) {
        super.paint(graphics)
    }
    

    paintPlacementDebug(graphics) {
    }
}

import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory

