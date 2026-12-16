#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.configuration
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.game.configuration.GameConfigurationCentral
# java-import org.allbinary.game.configuration.GameConfigurationSingleton
# java-import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups
# java-import org.allbinary.game.configuration.feature.GameFeatureFactory
# java-import org.allbinary.game.configuration.feature.SensorFeatureFactory
# java-import org.allbinary.init.InitInterface
# java-interfaces GDGameGameFeatures InitInterface

mutable struct GDGameGameFeatures <: JObject
    GRAPHICS_OPTIONS_pGDGameGameFeatures::Any
    GDGameGameFeatures() = new(nothing)
end


function initFieldsGDGameGameFeatures(this::GDGameGameFeatures)
    this.GRAPHICS_OPTIONS_pGDGameGameFeatures = "Graphics Options"
    nothing
end


function initGDGameGameFeatures(this::GDGameGameFeatures)
        initFieldsGDGameGameFeatures(this)
        nothing
        nothing
end

function newGDGameGameFeatures()
    initializeJavaClass(GDGameGameFeatures)
    this = GDGameGameFeatures()
    initGDGameGameFeatures(this)
    this
end


function init(this::GDGameGameFeatures)
        local sensorFeatureFactory = AllBinary.getInstance(SensorFeatureFactory)
        local gameFeatureFactory = AllBinary.getInstance(GameFeatureFactory)
        local gameConfigurationSingleton = AllBinary.getInstance(GameConfigurationSingleton)
        local gameConfigurationCentral = AllBinary.getInstance(GameConfigurationCentral)
        AllBinary.add(gameConfigurationSingleton, gameConfigurationCentral.VIBRATION)
        AllBinary.add(gameConfigurationSingleton, gameConfigurationCentral.ORIENTATION)
        AllBinary.add(gameConfigurationSingleton, gameConfigurationCentral.SPEED)
        local multipleList = AllBinary.newBasicArrayListD()
        AllBinary.add(multipleList, gameFeatureFactory.SOUND)
        AllBinary.add(multipleList, gameFeatureFactory.SCREEN_SHAKE)
        AllBinary.add(AllBinary.getMultipleInstance(GameFeatureChoiceGroups), this.GRAPHICS_OPTIONS_pGDGameGameFeatures, multipleList)
        nothing
end

