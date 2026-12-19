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

class GDSingleAnimationBehavior is GDAnimationBehaviorBase {
  javaClassName { "org.allbinary.game.layer.GDSingleAnimationBehavior" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDSingleAnimationBehavior.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  elapsedTime { _elapsedTime }
  elapsedTime=(value) { _elapsedTime = value }

  initZeroes_GDSingleAnimationBehavior() {
    _elapsedTime = 0
  }
  initFields_GDSingleAnimationBehavior() {
        _elapsedTime = 0
  }

  construct new() {
    initZeroes_GDSingleAnimationBehavior()
    super()
    initFields_GDSingleAnimationBehavior()
  }
    

    static getInstance() {
        return GDSingleAnimationBehavior.instance
    }
    

    animate(gdObject, initIndexedAnimationInterfaceArray, timeDelta) {
        var jerror0 = Fiber.new {
            _elapsedTime = JR.i32(_elapsedTime + timeDelta)
            if ((_elapsedTime > 200)) {
                _elapsedTime = JR.i32(_elapsedTime - 200)
                initIndexedAnimationInterfaceArray[gdObject.animation].nextFrame()
            }
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            var commonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e)
        }
    }
}

import "../../../../org/allbinary/string/CommonStrings" for CommonStrings

