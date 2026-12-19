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
import "./GDAnimationBehaviorBaseFactory" for GDAnimationBehaviorBaseFactory

class GDSingleAnimationBehaviorFactory is GDAnimationBehaviorBaseFactory {
  javaClassName { "org.allbinary.game.layer.GDSingleAnimationBehaviorFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDSingleAnimationBehaviorFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_GDSingleAnimationBehaviorFactory() {
  }
  initFields_GDSingleAnimationBehaviorFactory() {
  }

  construct new() {
    initZeroes_GDSingleAnimationBehaviorFactory()
    super()
    initFields_GDSingleAnimationBehaviorFactory()
  }
    

    static getInstance() {
        return GDSingleAnimationBehaviorFactory.instance
    }
    

    create() {
        return GDSingleAnimationBehavior.new()
    }
}

import "./GDSingleAnimationBehavior" for GDSingleAnimationBehavior

