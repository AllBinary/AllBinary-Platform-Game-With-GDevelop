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

class TempGameLayerUtil is JObject {
  javaClassName { "org.allbinary.game.layer.special.TempGameLayerUtil" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = TempGameLayerUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  gameLayerArray { _gameLayerArray }
  gameLayerArray=(value) { _gameLayerArray = value }

  initZeroes_TempGameLayerUtil() {
    _gameLayerArray = null
  }
  initFields_TempGameLayerUtil() {
        _gameLayerArray = List.filled(5, null)
  }

  construct new() {
    initZeroes_TempGameLayerUtil()
    super()
    initFields_TempGameLayerUtil()
  }
    

    static getInstance() {
        return TempGameLayerUtil.instance
    }
    

    clear() {
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < 5))) break
            _gameLayerArray[index] = null
            }
        }
    }
    

    clear2() {
        this.clear()
    }
}


