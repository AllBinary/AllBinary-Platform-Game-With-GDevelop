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

class BaseOffsetBehavior is JObject {
  javaClassName { "org.allbinary.game.layout.BaseOffsetBehavior" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = BaseOffsetBehavior.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_BaseOffsetBehavior() {
  }
  initFields_BaseOffsetBehavior() {
  }

  construct new() {
    initZeroes_BaseOffsetBehavior()
    super()
    initFields_BaseOffsetBehavior()
  }
    

    static getInstance() {
        return BaseOffsetBehavior.instance
    }
    

    PointX(value) {
        return 0
    }
    

    PointY(value) {
        return 0
    }
}


