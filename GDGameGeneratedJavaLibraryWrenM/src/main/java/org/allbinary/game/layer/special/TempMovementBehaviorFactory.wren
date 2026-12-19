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

class TempMovementBehaviorFactory is JObject {
  javaClassName { "org.allbinary.game.layer.special.TempMovementBehaviorFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = TempMovementBehaviorFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  movementBehavior { _movementBehavior }
  movementBehavior=(value) { _movementBehavior = value }

  initZeroes_TempMovementBehaviorFactory() {
    _movementBehavior = null
  }
  initFields_TempMovementBehaviorFactory() {
        _movementBehavior = TempMovementBehavior.NULL_TEMP_MOVEMENT_BEHAVIOR
  }

  construct new() {
    initZeroes_TempMovementBehaviorFactory()
    super()
    initFields_TempMovementBehaviorFactory()
  }
    

    static getInstance() {
        return TempMovementBehaviorFactory.instance
    }
}

import "./TempMovementBehavior" for TempMovementBehavior

