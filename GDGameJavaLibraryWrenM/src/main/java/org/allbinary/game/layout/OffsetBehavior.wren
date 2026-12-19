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
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR
import "./BaseOffsetBehavior" for BaseOffsetBehavior

class OffsetBehavior is BaseOffsetBehavior {
  javaClassName { "org.allbinary.game.layout.OffsetBehavior" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = OffsetBehavior.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_OffsetBehavior() {
  }
  initFields_OffsetBehavior() {
  }

  construct new() {
    initZeroes_OffsetBehavior()
    super()
    initFields_OffsetBehavior()
  }
    

    static getInstance() {
        return OffsetBehavior.instance
    }
    

    PointX(value) {
        return value
    }
    

    PointY(value) {
        return value
    }
}


