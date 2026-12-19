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
// package org.allbinary.game.layer.form

import "../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../org/allbinary/game/layer/GDAnimationBehaviorBaseFactory" for GDAnimationBehaviorBaseFactory

class GDTextInputAnimationBehaviorFactory is GDAnimationBehaviorBaseFactory {
  javaClassName { "org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDTextInputAnimationBehaviorFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_GDTextInputAnimationBehaviorFactory() {
  }
  initFields_GDTextInputAnimationBehaviorFactory() {
  }

  construct new() {
    initZeroes_GDTextInputAnimationBehaviorFactory()
    super()
    initFields_GDTextInputAnimationBehaviorFactory()
  }
    

    static getInstance() {
        return GDTextInputAnimationBehaviorFactory.instance
    }
    

    create() {
        return GDTextInputAnimationBehavior.new()
    }
}

import "./GDTextInputAnimationBehavior" for GDTextInputAnimationBehavior

