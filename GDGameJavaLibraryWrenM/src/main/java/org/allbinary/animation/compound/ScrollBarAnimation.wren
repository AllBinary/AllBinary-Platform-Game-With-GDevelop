/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.animation.compound

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/IndexedAnimation" for IndexedAnimation

//Similar to Slider
class ScrollBarAnimation is IndexedAnimation {
  javaClassName { "org.allbinary.animation.compound.ScrollBarAnimation" }

  animationInterfaceArray { _animationInterfaceArray }
  animationInterfaceArray=(value) { _animationInterfaceArray = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  dy { _dy }
  dy=(value) { _dy = value }
  value { _value }
  value=(value) { _value = value }
  hasFocus { _hasFocus }
  hasFocus=(value) { _hasFocus = value }

  initZeroes_ScrollBarAnimation() {
    _animationInterfaceArray = null
    _width = 0
    _height = 0
    _dy = 0
    _value = 0
    _hasFocus = false
  }
  initFields_ScrollBarAnimation() {
        
        
        
        
        
        
  }
    
    construct new(animationInterfaceArray, width, height, animationBehavior) {
    initZeroes_ScrollBarAnimation()
        super(animationBehavior)
        initFields_ScrollBarAnimation()
        _animationInterfaceArray = animationInterfaceArray
        _dy = _animationInterfaceArray[3].getDy()
        _width = width
        _height = height
    }
    

    dxhack() {
        if (J2MEUtil.isHTML()) {
            return JR.idiv(JR.i32(_height * 2), 3)
        } else {
            return _height
        }
    }
    

    setFrame(frameIndex) {
        if (true) {
            var index = _animationInterfaceArray.count
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            _animationInterfaceArray[index].setFrame(frameIndex)
            }
        }
    }
    

    getFrame() {
        return _animationInterfaceArray[0].getFrame()
    }
    

    getSize() {
        return _animationInterfaceArray[0].getSize()
    }
    

    previousFrame() {
        if (true) {
            var index = _animationInterfaceArray.count
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            _animationInterfaceArray[index].previousFrame()
            }
        }
    }
    

    setSequence(sequence) {
    }
    

    getSequence() {
        return PrimitiveIntUtil.getArrayInstance()
    }
    

    nextFrame() {
        if (true) {
            var index = _animationInterfaceArray.count
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            _animationInterfaceArray[index].nextFrame()
            }
        }
    }
    

    paintXY(graphics, x, y) {
        var size = _animationInterfaceArray.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            _animationInterfaceArray[index].paintXY(graphics, x, y)
            }
        }
    }
    

    paintThreedXYZ(graphics, x, y, z) {
        var size = _animationInterfaceArray.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            _animationInterfaceArray[index].paintThreedXYZ(graphics, x, y, z)
            }
        }
    }
    

    getAnimationInterfaceArray() {
        return _animationInterfaceArray
    }
    

    setAnimationInterfaceArray(animationInterfaceArray) {
        _animationInterfaceArray = animationInterfaceArray
    }
    

    setValue(value) {
        if (((value >= 0) && (value < 101))) {
            _value = value
            var newDy = JR.i32(_dy + (JR.idiv(JR.i32(value * _height), 100)))
            _animationInterfaceArray[3].setDy(newDy)
        }
    }
    

    setValue2(thumbY) {
        var usedThumbX = thumbY
        var maxY = _height
        if (((thumbY >= _dy) && (thumbY < JR.i32(_dy + _height)))) {
        } else if ((thumbY < 0)) {
            usedThumbX = 0
        } else if ((thumbY > maxY)) {
            usedThumbX = maxY
        }
        var value = (JR.idiv(JR.i32(100 * usedThumbX), _height))
        if ((value > 100)) {
            value = 100
        }
        this.setValue(value)
    }
    

    getThumbDy() {
        return _animationInterfaceArray[3].getDy()
    }
    

    getThumbHeight() {
        return _animationInterfaceArray[3].getHeight()
    }
    

    getValue() {
        return _value
    }
    

    setFocus(hasFocus) {
        _hasFocus = hasFocus
    }
}

import "../../../../org/allbinary/J2MEUtil" for J2MEUtil
import "../../../../org/allbinary/logic/math/PrimitiveIntUtil" for PrimitiveIntUtil

