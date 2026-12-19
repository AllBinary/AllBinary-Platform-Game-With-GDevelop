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
import "./BaseGDNodeStats" for BaseGDNodeStats

class GDNodeStatsFactory is BaseGDNodeStats {
  javaClassName { "org.allbinary.game.layout.GDNodeStatsFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = BaseGDNodeStats.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  callCountGDNodeStats { _callCountGDNodeStats }
  callCountGDNodeStats=(value) { _callCountGDNodeStats = value }
  callStackGDNodeStats { _callStackGDNodeStats }
  callStackGDNodeStats=(value) { _callStackGDNodeStats = value }

  initZeroes_GDNodeStatsFactory() {
    _callCountGDNodeStats = null
    _callStackGDNodeStats = null
  }
  initFields_GDNodeStatsFactory() {
        _callCountGDNodeStats = CallCountGDNodeStats.new()
        _callStackGDNodeStats = CallStackGDNodeStats.new()
  }

  construct new() {
    initZeroes_GDNodeStatsFactory()
    super()
    initFields_GDNodeStatsFactory()
  }
    

    static getInstance() {
        return GDNodeStatsFactory.instance
    }
    

    reset() {
        _callCountGDNodeStats.reset()
        _callStackGDNodeStats.reset()
    }
    

    push(index, name) {
        _callCountGDNodeStats.push(index, name)
        _callStackGDNodeStats.push(index, name)
    }
    

    log(stringBuilder, anyType) {
        _callCountGDNodeStats.log(stringBuilder)
        _callStackGDNodeStats.log(stringBuilder, anyType)
    }
}

import "./CallCountGDNodeStats" for CallCountGDNodeStats
import "./CallStackGDNodeStats" for CallStackGDNodeStats

