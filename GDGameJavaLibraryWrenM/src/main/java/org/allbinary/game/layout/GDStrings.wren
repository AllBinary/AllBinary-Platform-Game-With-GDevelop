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

class GDStrings is JObject {
  javaClassName { "org.allbinary.game.layout.GDStrings" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDStrings.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  CANVAS_NEW { _CANVAS_NEW }
  CANVAS_NEW=(value) { _CANVAS_NEW = value }
  SCENE_NEW { _SCENE_NEW }
  SCENE_NEW=(value) { _SCENE_NEW = value }
  LONG_RUNNING_WHILE_LOOP { _LONG_RUNNING_WHILE_LOOP }
  LONG_RUNNING_WHILE_LOOP=(value) { _LONG_RUNNING_WHILE_LOOP = value }

  initZeroes_GDStrings() {
    _CANVAS_NEW = null
    _SCENE_NEW = null
    _LONG_RUNNING_WHILE_LOOP = null
  }
  initFields_GDStrings() {
        _CANVAS_NEW = "Canvas is to new to process this action: "
        _SCENE_NEW = "Scene is to new to process this action: "
        _LONG_RUNNING_WHILE_LOOP = " Long Running While Loop: "
  }

  construct new() {
    initZeroes_GDStrings()
    super()
    initFields_GDStrings()
  }
    

    static getInstance() {
        return GDStrings.instance
    }
}


