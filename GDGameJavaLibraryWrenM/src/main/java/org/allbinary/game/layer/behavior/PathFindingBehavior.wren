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
// package org.allbinary.game.layer.behavior

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDBehavior" for GDBehavior

class PathFindingBehavior is GDBehavior {
  javaClassName { "org.allbinary.game.layer.behavior.PathFindingBehavior" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = PathFindingBehavior.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_PathFindingBehavior() {
  }
  initFields_PathFindingBehavior() {
  }
    

    static getInstance() {
        return PathFindingBehavior.instance
    }
    
    construct new() {
    initZeroes_PathFindingBehavior()
        super()
        initFields_PathFindingBehavior()
    }
    

    process(gameLayerList, index, graphics) {
        var gameLayer = gameLayerList.get(index)
        var gdObject = gameLayer.gdObject
        if ((gdObject == null)) {
            return false
        }
        return false
    }
    

    setTarget(sourceGameLayer, targetGameLayer, x, y) {
        targetGameLayer.setAllBinaryGameLayerManager(sourceGameLayer.allBinaryGameLayerManagerP)
        var pathFindingLayerInterface = (sourceGameLayer)
        pathFindingLayerInterface.setTarget(targetGameLayer)
    }
}


