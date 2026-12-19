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

class ResetAnimationBehavior is JObject {
  javaClassName { "org.allbinary.game.layer.ResetAnimationBehavior" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ResetAnimationBehavior.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_ResetAnimationBehavior() {
  }
  initFields_ResetAnimationBehavior() {
  }

  construct new() {
    initZeroes_ResetAnimationBehavior()
    super()
    initFields_ResetAnimationBehavior()
  }
    

    static getInstance() {
        return ResetAnimationBehavior.instance
    }
    

    resetAnimation(indexedAnimationInterfaceArray, animationIndex) {
        indexedAnimationInterfaceArray[animationIndex].setFrame(0)
    }
}


