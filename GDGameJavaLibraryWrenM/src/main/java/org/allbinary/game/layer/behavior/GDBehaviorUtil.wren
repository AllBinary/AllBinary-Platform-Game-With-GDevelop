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

import "../../../../../allbinary_java" for JObject, JException, JR, RuntimeException

class GDBehaviorUtil is JObject {
  javaClassName { "org.allbinary.game.layer.behavior.GDBehaviorUtil" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDBehaviorUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  PATHFINDING_BEHAVIOR_INDEX { _PATHFINDING_BEHAVIOR_INDEX }
  PATHFINDING_BEHAVIOR_INDEX=(value) { _PATHFINDING_BEHAVIOR_INDEX = value }
  DRAGGABLE_BEHAVIOR_INDEX { _DRAGGABLE_BEHAVIOR_INDEX }
  DRAGGABLE_BEHAVIOR_INDEX=(value) { _DRAGGABLE_BEHAVIOR_INDEX = value }
  PHYSICS2_BEHAVIOR_INDEX { _PHYSICS2_BEHAVIOR_INDEX }
  PHYSICS2_BEHAVIOR_INDEX=(value) { _PHYSICS2_BEHAVIOR_INDEX = value }
  TOPDOWNMOVEMENT_BEHAVIOR_INDEX { _TOPDOWNMOVEMENT_BEHAVIOR_INDEX }
  TOPDOWNMOVEMENT_BEHAVIOR_INDEX=(value) { _TOPDOWNMOVEMENT_BEHAVIOR_INDEX = value }
  SPRITEPROJECTION_BEHAVIOR_INDEX { _SPRITEPROJECTION_BEHAVIOR_INDEX }
  SPRITEPROJECTION_BEHAVIOR_INDEX=(value) { _SPRITEPROJECTION_BEHAVIOR_INDEX = value }
  MAX { _MAX }
  MAX=(value) { _MAX = value }

  initZeroes_GDBehaviorUtil() {
    _PATHFINDING_BEHAVIOR_INDEX = 0
    _DRAGGABLE_BEHAVIOR_INDEX = 0
    _PHYSICS2_BEHAVIOR_INDEX = 0
    _TOPDOWNMOVEMENT_BEHAVIOR_INDEX = 0
    _SPRITEPROJECTION_BEHAVIOR_INDEX = 0
    _MAX = 0
  }
  initFields_GDBehaviorUtil() {
        _PATHFINDING_BEHAVIOR_INDEX = 0
        _DRAGGABLE_BEHAVIOR_INDEX = 1
        _PHYSICS2_BEHAVIOR_INDEX = 2
        _TOPDOWNMOVEMENT_BEHAVIOR_INDEX = JR.i32(_PHYSICS2_BEHAVIOR_INDEX + 1)
        _SPRITEPROJECTION_BEHAVIOR_INDEX = JR.i32(_TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1)
        _MAX = JR.i32(_SPRITEPROJECTION_BEHAVIOR_INDEX + 1)
  }

  construct new() {
    initZeroes_GDBehaviorUtil()
    super()
    initFields_GDBehaviorUtil()
  }
    

    static getInstance() {
        return GDBehaviorUtil.instance
    }
    

    getInstance(index) {
        if ((index == _PATHFINDING_BEHAVIOR_INDEX)) {
            return PathFindingBehavior.getInstance()
        } else if ((index == _DRAGGABLE_BEHAVIOR_INDEX)) {
            return DraggableBehavior.getInstance()
        } else {
            Fiber.abort(JR.exception("RuntimeException", null))
        }
    }
}

import "./DraggableBehavior" for DraggableBehavior
import "./PathFindingBehavior" for PathFindingBehavior

