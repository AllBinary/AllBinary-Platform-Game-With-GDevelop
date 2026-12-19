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
// package org.allbinary.game.gd.input

import "../../../../../allbinary_java" for JObject, JException, JR

class GDGameGameInputMappingFactory is JObject {
  javaClassName { "org.allbinary.game.gd.input.GDGameGameInputMappingFactory" }

    static SINGLETON {
    if (__SINGLETON_set == null) {
      __SINGLETON_set = true
      __SINGLETON = GDGameGameInputMappingFactory.new()
    }
    return __SINGLETON
  }
  static SINGLETON=(value) {
    __SINGLETON_set = true
    __SINGLETON = value
  }
  gameInputMappingArray { _gameInputMappingArray }
  gameInputMappingArray=(value) { _gameInputMappingArray = value }

  initZeroes_GDGameGameInputMappingFactory() {
    _gameInputMappingArray = null
  }
  initFields_GDGameGameInputMappingFactory() {
        _gameInputMappingArray = List.filled(7, null)
  }
    

    static getInstance() {
        return GDGameGameInputMappingFactory.SINGLETON
    }
    
    construct new() {
    initZeroes_GDGameGameInputMappingFactory()
        super()
        initFields_GDGameGameInputMappingFactory()
        var gameKeyFactory = GameKeyFactory.getInstance()
        _gameInputMappingArray[0] = GameInputMapping.new("Fire", gameKeyFactory.KEY_NUM1)
        _gameInputMappingArray[1] = GameInputMapping.new("Up", gameKeyFactory.UP)
        _gameInputMappingArray[2] = GameInputMapping.new("Left", gameKeyFactory.LEFT)
        _gameInputMappingArray[3] = GameInputMapping.new("Right", gameKeyFactory.RIGHT)
        _gameInputMappingArray[4] = GameInputMapping.new("Down", gameKeyFactory.DOWN)
        _gameInputMappingArray[5] = GameInputMapping.new("Zoom Out", gameKeyFactory.KEY_NUM3)
        _gameInputMappingArray[6] = GameInputMapping.new("Zoom In", gameKeyFactory.KEY_NUM0)
    }
    

    get() {
        return _gameInputMappingArray
    }
}

import "../../../../../org/allbinary/game/input/GameKeyFactory" for GameKeyFactory
import "../../../../../org/allbinary/game/input/mapping/GameInputMapping" for GameInputMapping

