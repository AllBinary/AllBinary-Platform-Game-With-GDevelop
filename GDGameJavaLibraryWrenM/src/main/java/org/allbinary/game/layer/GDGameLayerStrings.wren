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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR

class GDGameLayerStrings is JObject {
  javaClassName { "org.allbinary.game.layer.GDGameLayerStrings" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDGameLayerStrings.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  ADD_FORCE_AL { _ADD_FORCE_AL }
  ADD_FORCE_AL=(value) { _ADD_FORCE_AL = value }
  LENGTH { _LENGTH }
  LENGTH=(value) { _LENGTH = value }
  MULTIPLE_TIMES { _MULTIPLE_TIMES }
  MULTIPLE_TIMES=(value) { _MULTIPLE_TIMES = value }

  initZeroes_GDGameLayerStrings() {
    _ADD_FORCE_AL = null
    _LENGTH = null
    _MULTIPLE_TIMES = null
  }
  initFields_GDGameLayerStrings() {
        _ADD_FORCE_AL = "AddForceUsingPolarCoordinates"
        _LENGTH = "length: "
        _MULTIPLE_TIMES = "Attempting to add to cache more than 1 time: "
  }

  construct new() {
    initZeroes_GDGameLayerStrings()
    super()
    initFields_GDGameLayerStrings()
  }
    

    static getInstance() {
        return GDGameLayerStrings.instance
    }
}


