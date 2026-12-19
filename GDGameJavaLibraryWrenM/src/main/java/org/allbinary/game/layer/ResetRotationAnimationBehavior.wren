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

import "../../../../allbinary_java" for JObject, JException, JR
import "./ResetAnimationBehavior" for ResetAnimationBehavior

class ResetRotationAnimationBehavior is ResetAnimationBehavior {
  javaClassName { "org.allbinary.game.layer.ResetRotationAnimationBehavior" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ResetRotationAnimationBehavior.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  frameUtil { _frameUtil }
  frameUtil=(value) { _frameUtil = value }

  initZeroes_ResetRotationAnimationBehavior() {
    _frameUtil = null
  }
  initFields_ResetRotationAnimationBehavior() {
        _frameUtil = FrameUtil.getInstance()
  }

  construct new() {
    initZeroes_ResetRotationAnimationBehavior()
    super()
    initFields_ResetRotationAnimationBehavior()
  }
    

    static getInstance() {
        return ResetRotationAnimationBehavior.instance
    }
    

    resetAnimation(indexedAnimationInterfaceArray, animationIndex) {
        indexedAnimationInterfaceArray[animationIndex].setFrame(_frameUtil.getFrameForAngle(JR.i16(0), 1))
    }
}

import "../../../../org/allbinary/math/FrameUtil" for FrameUtil

