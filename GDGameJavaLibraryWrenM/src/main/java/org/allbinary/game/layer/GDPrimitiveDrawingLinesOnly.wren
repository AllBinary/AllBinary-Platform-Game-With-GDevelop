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

class GDPrimitiveDrawingLinesOnly is Animation {
  javaClassName { "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  NULL_ALLBINARY_LAYER { _NULL_ALLBINARY_LAYER }
  NULL_ALLBINARY_LAYER=(value) { _NULL_ALLBINARY_LAYER = value }
  colorAnimation { _colorAnimation }
  colorAnimation=(value) { _colorAnimation = value }
  linePathAnimation { _linePathAnimation }
  linePathAnimation=(value) { _linePathAnimation = value }
  pointList { _pointList }
  pointList=(value) { _pointList = value }

  initZeroes_GDPrimitiveDrawingLinesOnly() {
    _logUtil = null
    _pointFactory = null
    _NULL_ALLBINARY_LAYER = null
    _colorAnimation = null
    _linePathAnimation = null
    _pointList = null
  }
  initFields_GDPrimitiveDrawingLinesOnly() {
        _logUtil = LogUtil.getInstance()
        _pointFactory = PointFactory.getInstance()
        _NULL_ALLBINARY_LAYER = AllBinaryLayer.NULL_ALLBINARY_LAYER
        _colorAnimation = Animation.new()
        _linePathAnimation = LinePathAnimation.new()
        _pointList = BasicArrayListD.new()
  }

  construct new() {
    initZeroes_GDPrimitiveDrawingLinesOnly()
    super()
    initFields_GDPrimitiveDrawingLinesOnly()
  }
    

    nextFrame() {
    }
    

    clear() {
        _pointList.clear()
    }
    

    addFillColor(basicColor) {
        _colorAnimation.setBasicColorP(basicColor)
    }
    

    addLineV2(x, y, x2, y2, thickness) {
        _pointList.add(_pointFactory.createXY(x, y))
        _pointList.add(_pointFactory.createXY(x2, y2))
    }
    

    paintXY(graphics, x, y) {
        _colorAnimation.paintXY(graphics, x, y)
        var size = _pointList.size()
        var point = null
        var nextPoint = null
        if (true) {
            var index = 1
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 2)
                }
                jfirst = false
                if (!((index < size))) break
            point = _pointList.get(JR.i32(index - 1))
            nextPoint = _pointList.get(index)
            _linePathAnimation.paint(graphics, point, nextPoint, _NULL_ALLBINARY_LAYER)
            }
        }
    }
    

    paintThreedXYZ(graphics, x, y, z) {
    }
}

import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./LinePathAnimation" for LinePathAnimation

