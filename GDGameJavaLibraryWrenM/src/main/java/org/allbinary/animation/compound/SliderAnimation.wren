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

//Similar to ScollBar
class SliderAnimation is IndexedAnimation {
  javaClassName { "org.allbinary.animation.compound.SliderAnimation" }

  animationInterfaceArray { _animationInterfaceArray }
  animationInterfaceArray=(value) { _animationInterfaceArray = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  dx { _dx }
  dx=(value) { _dx = value }
  value { _value }
  value=(value) { _value = value }
  hasFocus { _hasFocus }
  hasFocus=(value) { _hasFocus = value }

  initZeroes_SliderAnimation() {
    _animationInterfaceArray = null
    _width = 0
    _height = 0
    _dx = 0
    _value = 0
    _hasFocus = false
  }
  initFields_SliderAnimation() {
        
        
        
        
        
        
  }
    
    construct new(animationInterfaceArray, width, height, animationBehavior) {
    initZeroes_SliderAnimation()
        super(animationBehavior)
        initFields_SliderAnimation()
        _animationInterfaceArray = animationInterfaceArray
        _dx = _animationInterfaceArray[3].getDx()
        _width = width
        _height = height
        var animation = _animationInterfaceArray[4]
        if (SWTUtil.isSWT) {
            var h = this.dxhack()
            animation.setDy(JR.i32(JR.idiv(-h, 3) * 2))
        } else {
            var h = this.dxhack()
            animation.setDy(JR.i32(-h + (JR.idiv(h, 10))))
        }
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
            var newDx = JR.i32(_dx + (JR.idiv(JR.i32(value * _width), 100)))
            _animationInterfaceArray[3].setDx(newDx)
            var customTextAnimation = (_animationInterfaceArray[4])
            customTextAnimation.setText(JR.str(_value))
            customTextAnimation.setDx((JR.i32(newDx + (JR.idiv(this.getThumbWidth(), 2))) - ((customTextAnimation.getWidth() / 2))))
        }
    }
    

    setValue2(thumbX) {
        var usedThumbX = thumbX
        var maxX = _width
        if (((thumbX >= _dx) && (thumbX < JR.i32(_dx + _width)))) {
        } else if ((thumbX < 0)) {
            usedThumbX = 0
        } else if ((thumbX > maxX)) {
            usedThumbX = maxX
        }
        var value = (JR.idiv(JR.i32(100 * usedThumbX), _width))
        if ((value > 100)) {
            value = 100
        }
        this.setValue(value)
    }
    

    getThumbDx() {
        return _animationInterfaceArray[3].getDx()
    }
    

    getThumbWidth() {
        return _animationInterfaceArray[3].getWidth()
    }
    

    getValue() {
        return _value
    }
    

    setFocus(hasFocus) {
        _hasFocus = hasFocus
    }
}

import "../../../../org/allbinary/J2MEUtil" for J2MEUtil
import "../../../../org/allbinary/game/layer/SWTUtil" for SWTUtil
import "../../../../org/allbinary/logic/math/PrimitiveIntUtil" for PrimitiveIntUtil

