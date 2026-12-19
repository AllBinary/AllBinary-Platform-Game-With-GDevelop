/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.game.configuration.persistance

import "../../../../../allbinary_java" for JObject, JException, JR, RuntimeException

class GDStructure is JObject {
  javaClassName { "org.allbinary.game.configuration.persistance.GDStructure" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDStructure.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  Size { _Size }
  Size=(value) { _Size = value }

  initZeroes_GDStructure() {
    _Size = 0
  }
  initFields_GDStructure() {
        _Size = -1
  }

  construct new() {
    initZeroes_GDStructure()
    super()
    initFields_GDStructure()
  }
    

    static getInstance() {
        return GDStructure.instance
    }
    

    getJSONType() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    toJSONAsString() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}


