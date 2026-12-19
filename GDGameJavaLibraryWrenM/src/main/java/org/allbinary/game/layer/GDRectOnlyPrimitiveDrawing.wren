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
import "../../../../org/allbinary/animation/Animation" for Animation

class GDRectOnlyPrimitiveDrawing is Animation {
  javaClassName { "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  rectangleFilledAnimation { _rectangleFilledAnimation }
  rectangleFilledAnimation=(value) { _rectangleFilledAnimation = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }

  initZeroes_GDRectOnlyPrimitiveDrawing() {
    _logUtil = null
    _rectangleFilledAnimation = null
    _x = 0
    _y = 0
  }
  initFields_GDRectOnlyPrimitiveDrawing() {
        _logUtil = LogUtil.getInstance()
        _rectangleFilledAnimation = ARectangleFilledAnimation.new()
        
        
  }

  construct new() {
    initZeroes_GDRectOnlyPrimitiveDrawing()
    super()
    initFields_GDRectOnlyPrimitiveDrawing()
  }
    

    nextFrame() {
    }
    

    addFillColor(basicColor) {
        _rectangleFilledAnimation.setBasicColorP(basicColor)
    }
    

    addFillRectangle(x, y, x2, y2) {
        _rectangleFilledAnimation.x = x
        _rectangleFilledAnimation.y = y
        _rectangleFilledAnimation.setWidth(JR.i32(x2 - x))
        _rectangleFilledAnimation.setHeight(JR.i32(y2 - y))
    }
    

    paintXY(graphics, x, y) {
        _rectangleFilledAnimation.paintXY(graphics, _x, _y)
    }
    

    paintThreedXYZ(graphics, x, y, z) {
    }
}

import "../../../../org/allbinary/animation/vector/ARectangleFilledAnimation" for ARectangleFilledAnimation
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil

