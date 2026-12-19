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
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR

class GDObjectStrings is JObject {
  javaClassName { "org.allbinary.game.layout.GDObjectStrings" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDObjectStrings.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  GDOBJECT { _GDOBJECT }
  GDOBJECT=(value) { _GDOBJECT = value }
  NAME { _NAME }
  NAME=(value) { _NAME = value }
  GD_GAME_LAYER_WAS_NULL { _GD_GAME_LAYER_WAS_NULL }
  GD_GAME_LAYER_WAS_NULL=(value) { _GD_GAME_LAYER_WAS_NULL = value }
  CALLING_GDNODE { _CALLING_GDNODE }
  CALLING_GDNODE=(value) { _CALLING_GDNODE = value }

  initZeroes_GDObjectStrings() {
    _GDOBJECT = null
    _NAME = null
    _GD_GAME_LAYER_WAS_NULL = null
    _CALLING_GDNODE = null
  }
  initFields_GDObjectStrings() {
        _GDOBJECT = "GDObject"
        _NAME = "name"
        _GD_GAME_LAYER_WAS_NULL = "GDGameLayer was null"
        _CALLING_GDNODE = " calling GDNode: "
  }

  construct new() {
    initZeroes_GDObjectStrings()
    super()
    initFields_GDObjectStrings()
  }
    

    static getInstance() {
        return GDObjectStrings.instance
    }
}


