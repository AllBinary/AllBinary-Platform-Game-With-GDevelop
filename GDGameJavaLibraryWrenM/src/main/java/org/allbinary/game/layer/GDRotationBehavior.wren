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
import "./GDAnimationBehaviorBase" for GDAnimationBehaviorBase

class GDRotationBehavior is GDAnimationBehaviorBase {
  javaClassName { "org.allbinary.game.layer.GDRotationBehavior" }

  frameUtil { _frameUtil }
  frameUtil=(value) { _frameUtil = value }
  rotationAnimationInterfaceArrayP { _rotationAnimationInterfaceArrayP }
  rotationAnimationInterfaceArrayP=(value) { _rotationAnimationInterfaceArrayP = value }

  initZeroes_GDRotationBehavior() {
    _frameUtil = null
    _rotationAnimationInterfaceArrayP = null
  }
  initFields_GDRotationBehavior() {
        _frameUtil = FrameUtil.getInstance()
        _rotationAnimationInterfaceArrayP = NullRotationAnimationFactory.getFactoryInstance().NULL_ROTATION_ANIMATION_ARRAY
  }

  construct new() {
    initZeroes_GDRotationBehavior()
    super()
    initFields_GDRotationBehavior()
  }
    

    init(gdObject, animationInterfaceFactoryInterfaceArray) {
        var size = animationInterfaceFactoryInterfaceArray.count
        var initIndexedAnimationInterfaceArray = List.filled(size, null)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            var jerror0 = Fiber.new {
                initIndexedAnimationInterfaceArray[index] = animationInterfaceFactoryInterfaceArray[index].getInstance(0)
            }.try()
            if (jerror0 != null) {
                var e = JR.caught(jerror0)
                var commonStrings = CommonStrings.getInstance()
                this.logUtil.put(JR.objectString(StringMaker.new().append(JR.objectString(animationInterfaceFactoryInterfaceArray[index])).append(" index: ").appendint(index)), this, commonStrings.CONSTRUCTOR, e)
                this.logUtil.put(JR.objectString(gdObject), this, commonStrings.CONSTRUCTOR, e)
            }
            }
        }
        _rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray
        return initIndexedAnimationInterfaceArray
    }
    

    setAnimationArray(rotationAnimationInterfaceArray) {
        _rotationAnimationInterfaceArrayP = rotationAnimationInterfaceArray
    }
    

    getRotationAnimationInterfaceArray() {
        return _rotationAnimationInterfaceArrayP
    }
    

    set(gameLayer, gdObject) {
        var size = _rotationAnimationInterfaceArrayP.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            _rotationAnimationInterfaceArrayP[index].setFrame(_frameUtil.getFrameForAngle(JR.i16(0), 1))
            }
        }
    }
    

    setRotation(gameLayer, angleAdjustment) {
        var gdObject = gameLayer.gdObject
        var rotationAnimation = null
        rotationAnimation = _rotationAnimationInterfaceArrayP[gdObject.animation]
        if ((JR.i32(angleAdjustment) > 0)) {
            var value = angleAdjustment
            while ((JR.i32(value) > 0)) {
                rotationAnimation.nextRotation()
                value = JR.i32(value - 1)
            }
        } else {
            var value = angleAdjustment
            while ((JR.i32(value) < 0)) {
                rotationAnimation.previousRotation()
                value = JR.i32(value + 1)
            }
        }
    }
    

    toString(gdObject, stringBuffer) {
        var rotationAnimation = _rotationAnimationInterfaceArrayP[gdObject.animation]
        stringBuffer.append(GraphicsStrings.getInstance().ANGLE).appendint(JR.i32(rotationAnimation.getAngleInfoP().getAngle()))
    }
}

import "../../../../org/allbinary/animation/NullRotationAnimationFactory" for NullRotationAnimationFactory
import "../../../../org/allbinary/graphics/GraphicsStrings" for GraphicsStrings
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/math/FrameUtil" for FrameUtil

