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
import "./ScalableBaseProcessor" for ScalableBaseProcessor

class ScalableProcessor is ScalableBaseProcessor {
  javaClassName { "org.allbinary.game.layer.ScalableProcessor" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ScalableProcessor.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_ScalableProcessor() {
  }
  initFields_ScalableProcessor() {
  }

  construct new() {
    initZeroes_ScalableProcessor()
    super()
    initFields_ScalableProcessor()
  }
    

    static getInstance() {
        return ScalableProcessor.instance
    }
    

    process(gameLayer, initIndexedAnimationInterface) {
        var gdObject = gameLayer.gdObject
        initIndexedAnimationInterface.setScale(gdObject.scaleX, gdObject.scaleY)
    }
}


