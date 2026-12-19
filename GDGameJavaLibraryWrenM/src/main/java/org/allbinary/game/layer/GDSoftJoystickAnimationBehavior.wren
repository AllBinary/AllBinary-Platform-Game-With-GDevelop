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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDAnimationBehaviorBase" for GDAnimationBehaviorBase

class GDSoftJoystickAnimationBehavior is GDAnimationBehaviorBase {
  javaClassName { "org.allbinary.game.layer.GDSoftJoystickAnimationBehavior" }

  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  initialX { _initialX }
  initialX=(value) { _initialX = value }
  initialY { _initialY }
  initialY=(value) { _initialY = value }

  initZeroes_GDSoftJoystickAnimationBehavior() {
    _touchMotionGestureFactory = null
    _initialX = 0
    _initialY = 0
  }
  initFields_GDSoftJoystickAnimationBehavior() {
        _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        
        
  }

  construct new() {
    initZeroes_GDSoftJoystickAnimationBehavior()
    super()
    initFields_GDSoftJoystickAnimationBehavior()
  }
    

    init(gdObject, animationInterfaceFactoryInterfaceArray) {
        var indexedAnimationArray = super.init(gdObject, animationInterfaceFactoryInterfaceArray)
        var simultaneousCompoundIndexedAnimation = indexedAnimationArray[0]
        var animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1]
        _initialX = animation.getDx()
        _initialY = animation.getDy()
        return indexedAnimationArray
    }
    

    set(gameLayer, gdObject) {
        var simultaneousCompoundIndexedAnimation = gameLayer.getIndexedAnimationInterfaceArray()[0]
        var animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1]
        var softJoystickInterface = gdObject
        var point = softJoystickInterface.getPoint()
        if ((point == PointFactory.getInstance().ZERO_ZERO)) {
            animation.setDx(_initialX)
            animation.setDy(_initialY)
        } else {
            animation.setDx(((point.getX() - gameLayer.getXP()) - (JR.shr(gameLayer.getWidth(), 2))))
            animation.setDy(((point.getY() - gameLayer.getYP()) - (JR.shr(gameLayer.getHeight(), 2))))
        }
    }
}

import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" for TouchMotionGestureFactory

