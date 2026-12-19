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
// package org.allbinary.game.configuration

import "../../../../allbinary_java" for JObject, JException, JR

class GDGameGameFeatures is JObject {
  javaClassName { "org.allbinary.game.configuration.GDGameGameFeatures" }

  GRAPHICS_OPTIONS { _GRAPHICS_OPTIONS }
  GRAPHICS_OPTIONS=(value) { _GRAPHICS_OPTIONS = value }

  initZeroes_GDGameGameFeatures() {
    _GRAPHICS_OPTIONS = null
  }
  initFields_GDGameGameFeatures() {
        _GRAPHICS_OPTIONS = "Graphics Options"
  }
    
    construct new() {
    initZeroes_GDGameGameFeatures()
        super()
        initFields_GDGameGameFeatures()
    }
    

    init() {
        var sensorFeatureFactory = SensorFeatureFactory.getInstance()
        var gameFeatureFactory = GameFeatureFactory.getInstance()
        var gameConfigurationSingleton = GameConfigurationSingleton.getInstance()
        var gameConfigurationCentral = GameConfigurationCentral.getInstance()
        gameConfigurationSingleton.add(gameConfigurationCentral.VIBRATION)
        gameConfigurationSingleton.add(gameConfigurationCentral.ORIENTATION)
        gameConfigurationSingleton.add(gameConfigurationCentral.SPEED)
        var multipleList = BasicArrayListD.new()
        multipleList.add(gameFeatureFactory.SOUND)
        multipleList.add(gameFeatureFactory.SCREEN_SHAKE)
        GameFeatureChoiceGroups.getMultipleInstance().add(_GRAPHICS_OPTIONS, multipleList)
    }
}

import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/game/configuration/GameConfigurationCentral" for GameConfigurationCentral
import "../../../../org/allbinary/game/configuration/GameConfigurationSingleton" for GameConfigurationSingleton
import "../../../../org/allbinary/game/configuration/feature/GameFeatureChoiceGroups" for GameFeatureChoiceGroups
import "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" for GameFeatureFactory
import "../../../../org/allbinary/game/configuration/feature/SensorFeatureFactory" for SensorFeatureFactory

