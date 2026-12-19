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
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR

class GDInitialVariables is JObject {
  javaClassName { "org.allbinary.game.layout.GDInitialVariables" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDInitialVariables.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_GDInitialVariables() {
  }
  initFields_GDInitialVariables() {
  }

  construct new() {
    initZeroes_GDInitialVariables()
    super()
    initFields_GDInitialVariables()
  }
    

    static getInstance() {
        return GDInitialVariables.instance
    }
    

    reset() {
    }
}


