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

class GDIndividualAnimationBehavior is GDAnimationBehaviorBase {
  javaClassName { "org.allbinary.game.layer.GDIndividualAnimationBehavior" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDIndividualAnimationBehavior.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_GDIndividualAnimationBehavior() {
  }
  initFields_GDIndividualAnimationBehavior() {
  }

  construct new() {
    initZeroes_GDIndividualAnimationBehavior()
    super()
    initFields_GDIndividualAnimationBehavior()
  }
    

    static getInstance() {
        return GDIndividualAnimationBehavior.instance
    }
    

    animate(gdObject, initIndexedAnimationInterfaceArray, timeDelta) {
        var jerror0 = Fiber.new {
            var indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation]
            var indexedAnimationBehavior = indexedAnimation.getAnimationBehavior()
            if (((indexedAnimationBehavior.loopTotal < 0) || !indexedAnimation.isLastFrame())) {
                indexedAnimationBehavior.elapsedTime = (indexedAnimationBehavior.elapsedTime + timeDelta)
                if ((indexedAnimationBehavior.elapsedTime > ((indexedAnimationBehavior.frameDelayTime / (gdObject.timeScale).abs)))) {
                    indexedAnimationBehavior.elapsedTime = 0
                    if ((gdObject.timeScale > 0)) {
                        indexedAnimation.nextFrame()
                    } else {
                        indexedAnimation.previousFrame()
                    }
                }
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

