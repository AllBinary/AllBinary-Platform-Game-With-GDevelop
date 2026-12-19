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
// package org.allbinary.game.layer.behavior

import "../../../../../allbinary_java" for JObject, JException, JR
import "./GDBehavior" for GDBehavior

class DestroyOutsideBehavior is GDBehavior {
  javaClassName { "org.allbinary.game.layer.behavior.DestroyOutsideBehavior" }

  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }

  initZeroes_DestroyOutsideBehavior() {
    _gameTickDisplayInfoSingleton = null
  }
  initFields_DestroyOutsideBehavior() {
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
  }

  construct new() {
    initZeroes_DestroyOutsideBehavior()
    super()
    initFields_DestroyOutsideBehavior()
  }
    

    process(gameLayerList, index, graphics) {
        var gameLayer = gameLayerList.get(index)
        var gdObject = gameLayer.gdObject
        if ((gdObject == null)) {
            return false
        }
        if ((gdObject.xP > (this.SceneWindowWidth() + gdObject.Width(graphics)))) {
            return true
        }
        if ((gdObject.yP > (this.SceneWindowHeight() + gdObject.Width(graphics)))) {
            return true
        }
        if ((gdObject.yP < -gdObject.Width(graphics))) {
            return true
        }
        if ((gdObject.xP < -gdObject.Height(graphics))) {
            return true
        }
        return false
    }
    

    SceneWindowWidth() {
        return _gameTickDisplayInfoSingleton.getLastWidth()
    }
    

    SceneWindowHeight() {
        return _gameTickDisplayInfoSingleton.getLastHeight()
    }
}

import "../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton

