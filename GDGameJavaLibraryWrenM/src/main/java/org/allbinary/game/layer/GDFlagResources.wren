/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/game/layer/waypoint/FlagGameResources" for FlagGameResources

class GDFlagResources is FlagGameResources {
  javaClassName { "org.allbinary.game.layer.GDFlagResources" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_GDFlagResources() {
  }
  initFields_GDFlagResources() {
  }
    

    static getInstance() {
        if ((GDFlagResources.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GDFlagResources.instance = GDFlagResources.new()
        }
        return GDFlagResources.instance
    }
    
    construct new() {
    initZeroes_GDFlagResources()
        super()
        initFields_GDFlagResources()
        var ROOT = "/gd_flag"
        var SMALL = "_64_by_64.png"
        var MEDIUM = SMALL
        var SIZE_FOUR = SMALL
        var SIZE_FIVE = SMALL
        var SIZE_SIX = SMALL
        var SIZE = [SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]
        super.init(ROOT, SIZE)
        this.NAME = "Player Waypoint"
    }
}

import "../../../../org/allbinary/logic/NullUtil" for NullUtil

