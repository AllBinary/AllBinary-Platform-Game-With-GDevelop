#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.configuration

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GameConfigurationCentral/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/GameConfigurationCentral" "jm_getInstance" args))
(defn- GameConfigurationSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/GameConfigurationSingleton" "jm_getInstance" args))
(defn- GameFeatureChoiceGroups/jm_getMultipleInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureChoiceGroups" "jm_getMultipleInstance" args))
(defn- GameFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" "jm_getInstance" args))
(defn- SensorFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/SensorFeatureFactory" "jm_getInstance" args))

# Java class GDGameGameFeatures
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameGameFeatures" :jname "org.allbinary.game.configuration.GDGameGameFeatures" :f_GRAPHICS_OPTIONS nil} jproto))
    (put this :f_GRAPHICS_OPTIONS "Graphics Options")
    this))
    
(set jm_init (fn jm_init [this]
        (var _sensorFeatureFactory (SensorFeatureFactory/jm_getInstance))
        (var _gameFeatureFactory (GameFeatureFactory/jm_getInstance))
        (var _gameConfigurationSingleton (GameConfigurationSingleton/jm_getInstance))
        (var _gameConfigurationCentral (GameConfigurationCentral/jm_getInstance))
        (JR/invoke _gameConfigurationSingleton :jm_add (_gameConfigurationCentral :f_VIBRATION))
        (JR/invoke _gameConfigurationSingleton :jm_add (_gameConfigurationCentral :f_ORIENTATION))
        (JR/invoke _gameConfigurationSingleton :jm_add (_gameConfigurationCentral :f_SPEED))
        (var _multipleList (BasicArrayListD/jnew_0))
        (JR/invoke _multipleList :jm_add (_gameFeatureFactory :f_SOUND))
        (JR/invoke _multipleList :jm_add (_gameFeatureFactory :f_SCREEN_SHAKE))
        (JR/invoke (GameFeatureChoiceGroups/jm_getMultipleInstance) :jm_add (this :f_GRAPHICS_OPTIONS) _multipleList)))

(set jproto @{:java-type "GDGameGameFeatures" :java-interfaces ["InitInterface" ] :jm_init jm_init :jm_init_0 jm_init})


