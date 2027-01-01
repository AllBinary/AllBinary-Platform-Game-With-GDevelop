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

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class GDPrimitiveDrawingAnimationFactory is JObject {
  javaClassName { "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory" }

  clearBetweenFrames { _clearBetweenFrames }
  clearBetweenFrames=(value) { _clearBetweenFrames = value }
  absolute { _absolute }
  absolute=(value) { _absolute = value }
  filled { _filled }
  filled=(value) { _filled = value }
  outlineSize { _outlineSize }
  outlineSize=(value) { _outlineSize = value }
  outlineColor { _outlineColor }
  outlineColor=(value) { _outlineColor = value }
  fillColor { _fillColor }
  fillColor=(value) { _fillColor = value }

  initZeroes_GDPrimitiveDrawingAnimationFactory() {
    _clearBetweenFrames = false
    _absolute = false
    _filled = false
    _outlineSize = 0
    _outlineColor = 0
    _fillColor = 0
  }
  initFields_GDPrimitiveDrawingAnimationFactory() {
        
        
        
        
        
        
  }
    
    construct new() {
    initZeroes_GDPrimitiveDrawingAnimationFactory()
        if (true) {
        var jdelegated = [false, true, 1, 0, 0xffffff]
        var absolute = jdelegated[0]
        var filled = jdelegated[1]
        var outlineSize = jdelegated[2]
        var outlineColor = jdelegated[3]
        var fillColor = jdelegated[4]
        if (true) {
        var jdelegated = [absolute, filled, outlineSize, outlineColor, fillColor, true]
        var absolute = jdelegated[0]
        var filled = jdelegated[1]
        var outlineSize = jdelegated[2]
        var outlineColor = jdelegated[3]
        var fillColor = jdelegated[4]
        var clearBetweenFrames = jdelegated[5]
        super()
        initFields_GDPrimitiveDrawingAnimationFactory()
        _clearBetweenFrames = clearBetweenFrames
        _absolute = absolute
        _filled = filled
        _outlineSize = (0).max(outlineSize)
        _outlineColor = outlineColor
        _fillColor = fillColor
    }
    }
    }
    
    construct new(absolute, filled, outlineSize, outlineColor, fillColor) {
    initZeroes_GDPrimitiveDrawingAnimationFactory()
        if (true) {
        var jdelegated = [absolute, filled, outlineSize, outlineColor, fillColor, true]
        var absolute = jdelegated[0]
        var filled = jdelegated[1]
        var outlineSize = jdelegated[2]
        var outlineColor = jdelegated[3]
        var fillColor = jdelegated[4]
        var clearBetweenFrames = jdelegated[5]
        super()
        initFields_GDPrimitiveDrawingAnimationFactory()
        _clearBetweenFrames = clearBetweenFrames
        _absolute = absolute
        _filled = filled
        _outlineSize = (0).max(outlineSize)
        _outlineColor = outlineColor
        _fillColor = fillColor
    }
    }
    
    construct new(absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames) {
    initZeroes_GDPrimitiveDrawingAnimationFactory()
        super()
        initFields_GDPrimitiveDrawingAnimationFactory()
        _clearBetweenFrames = clearBetweenFrames
        _absolute = absolute
        _filled = filled
        _outlineSize = (0).max(outlineSize)
        _outlineColor = outlineColor
        _fillColor = fillColor
    }
    

    drawing() {
        var drawing = GDPrimitiveDrawing.new()
        drawing.clearBetweenFrames = _clearBetweenFrames
        drawing.absolute = _absolute
        drawing.filled = _filled
        drawing.outlineSize = _outlineSize
        drawing.color(false, _outlineColor)
        drawing.color(true, _fillColor)
        return drawing
    }
    

    getInstance(instanceId) {
        return this.drawing()
    }
    

    getInstanceAnimation(animationInterface) {
        return this.drawing()
    }
    

    setInitialScale(scaleProperties) {
    }
}

import "./GDPrimitiveDrawing" for GDPrimitiveDrawing

