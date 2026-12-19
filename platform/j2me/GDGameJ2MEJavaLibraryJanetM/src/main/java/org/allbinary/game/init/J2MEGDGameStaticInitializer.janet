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
# package org.allbinary.game.init

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ProgressCanvasFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- GDGameGameFeatures/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/GDGameGameFeatures" "jnew_0" args))
(import ./GDGameStaticInitializer :as GDGameStaticInitializer)

# Java class J2MEGDGameStaticInitializer
(var jproto nil)
(var jnew_2 nil)
(var jm_initKey nil)
(var jm_init nil)
(var jm_setPlatformGameInitialized nil)
(var jm_isPlatformGameInitialized nil)

    
(set jnew_2 (fn jnew_2 [_resourceInitializationArray _portion]
    (var this (JR/constructorTable @{:jclass "J2MEGDGameStaticInitializer" :jname "org.allbinary.game.init.J2MEGDGameStaticInitializer" :f_platformGameInitialized false} jproto))
        (JR/initReceiver this GDGameStaticInitializer/jproto GDGameStaticInitializer/jnew_2 _resourceInitializationArray _portion)
    
    this))
    
(set jm_initKey (fn jm_initKey [this _portion]
        (JR/invokeFrom GDGameStaticInitializer/jproto this :jm_initKey _portion)))
    
(set jm_init (fn jm_init [this _abeClientInformation _commandListener _level]
        (JR/invokeFrom GDGameStaticInitializer/jproto this :jm_init _abeClientInformation _commandListener _level)
        (if (JR/invoke this :jm_isPlatformGameInitialized)
            (do
            (break)))
        (JR/invoke this :jm_setPlatformGameInitialized true)
        (JR/invoke (ProgressCanvasFactory/jm_getInstance) :jm_addNormalPortion 50 "Game Options")
        (JR/invoke (GDGameGameFeatures/jnew_0) :jm_init)))
    
(set jm_setPlatformGameInitialized (fn jm_setPlatformGameInitialized [this _platformGameInitialized]
        (set (this :f_platformGameInitialized) _platformGameInitialized)))
    
(set jm_isPlatformGameInitialized (fn jm_isPlatformGameInitialized [this]
        (this :f_platformGameInitialized)))

(set jproto (table/setproto @{:java-type "J2MEGDGameStaticInitializer" :java-interfaces [] :jm_initKey jm_initKey :jm_initKey_1 jm_initKey :jm_init jm_init :types_jm_init_3 ["Any" "AbeClientInformationInterface" "CommandListener" "INT" ]  :jm_init_3 jm_init :jm_setPlatformGameInitialized jm_setPlatformGameInitialized :jm_setPlatformGameInitialized_1 jm_setPlatformGameInitialized :jm_isPlatformGameInitialized jm_isPlatformGameInitialized :jm_isPlatformGameInitialized_0 jm_isPlatformGameInitialized} GDGameStaticInitializer/jproto))


