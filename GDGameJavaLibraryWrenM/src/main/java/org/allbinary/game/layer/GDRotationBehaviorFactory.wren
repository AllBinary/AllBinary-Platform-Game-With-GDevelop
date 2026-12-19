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

class GDRotationBehaviorFactory is GDAnimationBehaviorBaseFactory {
  javaClassName { "org.allbinary.game.layer.GDRotationBehaviorFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDRotationBehaviorFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_GDRotationBehaviorFactory() {
  }
  initFields_GDRotationBehaviorFactory() {
  }

  construct new() {
    initZeroes_GDRotationBehaviorFactory()
    super()
    initFields_GDRotationBehaviorFactory()
  }
    

    static getInstance() {
        return GDRotationBehaviorFactory.instance
    }
    

    create() {
        return GDRotationBehavior.new()
    }
}

import "./GDRotationBehavior" for GDRotationBehavior

