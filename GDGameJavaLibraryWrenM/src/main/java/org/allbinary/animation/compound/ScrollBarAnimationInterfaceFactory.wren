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

import "../../../../allbinary_java" for JObject, JException, JR
import "./CompoundAnimationInterfaceFactory" for CompoundAnimationInterfaceFactory

class ScrollBarAnimationInterfaceFactory is CompoundAnimationInterfaceFactory {
  javaClassName { "org.allbinary.animation.compound.ScrollBarAnimationInterfaceFactory" }

  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  scaleProperties { _scaleProperties }
  scaleProperties=(value) { _scaleProperties = value }

  initZeroes_ScrollBarAnimationInterfaceFactory() {
    _width = 0
    _height = 0
    _scaleProperties = null
  }
  initFields_ScrollBarAnimationInterfaceFactory() {
        
        
        _scaleProperties = ScaleProperties.instance
  }
    
    construct new(basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory) {
    initZeroes_ScrollBarAnimationInterfaceFactory()
        super(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
        initFields_ScrollBarAnimationInterfaceFactory()
        _width = width
        _height = height
    }
    

    createArray(size) {
        return List.filled(size, null)
    }
    

    createAnimation(animationInterfaceArray) {
        return ScrollBarAnimation.new(animationInterfaceArray, _scaleProperties.scaleWidth, _scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance())
    }
    

    setInitialScale(scaleProperties) {
        _scaleProperties = scaleProperties
    }
}

import "../../../../org/allbinary/media/ScaleProperties" for ScaleProperties
import "./ScrollBarAnimation" for ScrollBarAnimation

