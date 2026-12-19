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
// package org.allbinary.game.layer.behavior

import "../../../../../allbinary_java" for JObject, JException, JR
import "./GDBehavior" for GDBehavior

class DraggableBehavior is GDBehavior {
  javaClassName { "org.allbinary.game.layer.behavior.DraggableBehavior" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = DraggableBehavior.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_DraggableBehavior() {
  }
  initFields_DraggableBehavior() {
  }
    

    static getInstance() {
        return DraggableBehavior.instance
    }
    
    construct new() {
    initZeroes_DraggableBehavior()
        super()
        initFields_DraggableBehavior()
    }
    

    process(gameLayerList, index, graphics) {
        return false
    }
}


