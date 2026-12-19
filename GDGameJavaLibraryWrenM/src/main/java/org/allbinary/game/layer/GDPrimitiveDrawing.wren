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

class GDPrimitiveDrawing is Animation {
  javaClassName { "org.allbinary.game.layer.GDPrimitiveDrawing" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  animationListArray { _animationListArray }
  animationListArray=(value) { _animationListArray = value }
  circularIndexUtil { _circularIndexUtil }
  circularIndexUtil=(value) { _circularIndexUtil = value }
  colorAnimationInUseList { _colorAnimationInUseList }
  colorAnimationInUseList=(value) { _colorAnimationInUseList = value }
  colorAnimationCacheList { _colorAnimationCacheList }
  colorAnimationCacheList=(value) { _colorAnimationCacheList = value }
  aRetangleFilledAnimationInUseList { _aRetangleFilledAnimationInUseList }
  aRetangleFilledAnimationInUseList=(value) { _aRetangleFilledAnimationInUseList = value }
  aRetangleFilledAnimationCacheList { _aRetangleFilledAnimationCacheList }
  aRetangleFilledAnimationCacheList=(value) { _aRetangleFilledAnimationCacheList = value }
  animationList { _animationList }
  animationList=(value) { _animationList = value }

  initZeroes_GDPrimitiveDrawing() {
    _logUtil = null
    _animationListArray = null
    _circularIndexUtil = null
    _colorAnimationInUseList = null
    _colorAnimationCacheList = null
    _aRetangleFilledAnimationInUseList = null
    _aRetangleFilledAnimationCacheList = null
    _animationList = null
  }
  initFields_GDPrimitiveDrawing() {
        _logUtil = LogUtil.getInstance()
        _animationListArray = [BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new()]
        _circularIndexUtil = CircularIndexUtil.createInstance(_animationListArray.count)
        _colorAnimationInUseList = BasicArrayListD.new()
        _colorAnimationCacheList = BasicArrayListD.new()
        _aRetangleFilledAnimationInUseList = BasicArrayListD.new()
        _aRetangleFilledAnimationCacheList = BasicArrayListD.new()
        _animationList = _animationListArray[JR.i32(_animationListArray.count - 1)]
  }

  construct new() {
    initZeroes_GDPrimitiveDrawing()
    super()
    initFields_GDPrimitiveDrawing()
  }
    

    nextFrame() {
        _animationList = _animationListArray[_circularIndexUtil.getIndex()]
        _circularIndexUtil.next()
        _animationListArray[_circularIndexUtil.getIndex()].clear()
        _colorAnimationCacheList.addAllList(_colorAnimationInUseList)
        _colorAnimationInUseList.clear()
        _aRetangleFilledAnimationCacheList.addAllList(_aRetangleFilledAnimationInUseList)
        _aRetangleFilledAnimationInUseList.clear()
    }
    

    addFillColor(basicColor) {
        if ((_colorAnimationCacheList.size() == 0)) {
            var colorAnimation = Animation.new()
            colorAnimation.setBasicColorP(basicColor)
            _animationListArray[_circularIndexUtil.getIndex()].add(colorAnimation)
            _colorAnimationInUseList.add(colorAnimation)
        } else {
            var colorAnimation = _colorAnimationCacheList.removeAt(JR.i32(_colorAnimationCacheList.size() - 1))
            colorAnimation.setBasicColorP(basicColor)
            _animationListArray[_circularIndexUtil.getIndex()].add(colorAnimation)
            _colorAnimationInUseList.add(colorAnimation)
        }
    }
    

    addFillRectangle(x, y, x2, y2) {
        if ((_aRetangleFilledAnimationCacheList.size() == 0)) {
            var rectangleFilledAnimation = ARectangleFilledAnimation.new()
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation.setWidth(JR.i32(x2 - x))
            rectangleFilledAnimation.setHeight(JR.i32(y2 - y))
            _animationListArray[_circularIndexUtil.getIndex()].add(rectangleFilledAnimation)
            _aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation)
        } else {
            var rectangleFilledAnimation = _aRetangleFilledAnimationCacheList.removeAt(JR.i32(_aRetangleFilledAnimationCacheList.size() - 1))
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation.setWidth(JR.i32(x2 - x))
            rectangleFilledAnimation.setHeight(JR.i32(y2 - y))
            _animationListArray[_circularIndexUtil.getIndex()].add(rectangleFilledAnimation)
            _aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation)
        }
    }
    

    paintXY(graphics, x, y) {
        var animationList = _animationList
        var size = animationList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            (animationList.get(index)).paintXY(graphics, x, y)
            }
        }
    }
    

    paintThreedXYZ(graphics, x, y, z) {
        var animationList = _animationList
        var size = animationList.size()
        var animation = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            animation = animationList.get(index)
            animation.paintThreedXYZ(graphics, x, y, z)
            }
        }
    }
}

import "../../../../org/allbinary/animation/vector/ARectangleFilledAnimation" for ARectangleFilledAnimation
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/util/CircularIndexUtil" for CircularIndexUtil

