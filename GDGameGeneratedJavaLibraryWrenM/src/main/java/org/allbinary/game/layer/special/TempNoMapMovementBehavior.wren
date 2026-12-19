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
// package org.allbinary.game.layer.special

import "../../../../../allbinary_java" for JObject, JException, JR
import "./TempMovementBehavior" for TempMovementBehavior

class TempNoMapMovementBehavior is TempMovementBehavior {
  javaClassName { "org.allbinary.game.layer.special.TempNoMapMovementBehavior" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = TempNoMapMovementBehavior.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_TempNoMapMovementBehavior() {
  }
  initFields_TempNoMapMovementBehavior() {
  }

  construct new() {
    initZeroes_TempNoMapMovementBehavior()
    super()
    initFields_TempNoMapMovementBehavior()
  }
    

    static getInstance() {
        return TempNoMapMovementBehavior.instance
    }
}


