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
(defn- GDGameJ2MEEarlyResourceInitialization/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization" "jnew_0" args))
(import ./BasicBuildGameInitializerFactory :as BasicBuildGameInitializerFactory)
(defn- J2MEGDGameStaticInitializer/jnew_2 [& args] (JR/call jfile "./J2MEGDGameStaticInitializer" "jnew_2" args))
(defn- GDGameResourceInitialization/jnew_0 [& args] (JR/call jfile "./GDGameResourceInitialization" "jnew_0" args))
(defn- GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization/jnew_0 [& args] (JR/call jfile "./GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization" "jnew_0" args))
(defn- GDGameJ2MEAnimationInterfaceFactoryResourceInitialization/jnew_0 [& args] (JR/call jfile "./GDGameJ2MEAnimationInterfaceFactoryResourceInitialization" "jnew_0" args))

# Java class GDGameStaticInitializerFactory
(var jproto nil)
(var jcell_STATIC :jnone)
(var jstatic_STATIC nil)
(var jsetstatic_STATIC nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_STATIC (fn jstatic_STATIC []
  (when (= jcell_STATIC :jnone) (set jcell_STATIC (J2MEGDGameStaticInitializer/jnew_2 @[(GDGameJ2MEEarlyResourceInitialization/jnew_0) (GDGameResourceInitialization/jnew_0) (GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization/jnew_0) (GDGameJ2MEAnimationInterfaceFactoryResourceInitialization/jnew_0)] 15)))
  jcell_STATIC))
(set jsetstatic_STATIC (fn jsetstatic_STATIC [value] (set jcell_STATIC value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameStaticInitializerFactory" :jname "org.allbinary.game.init.GDGameStaticInitializerFactory"} jproto))
    (JR/initReceiver this BasicBuildGameInitializerFactory/jproto BasicBuildGameInitializerFactory/jnew_0)
    this))

    
(set jm_getInstance (fn jm_getInstance [this]
        (jstatic_STATIC)))

(set jproto (table/setproto @{:java-type "GDGameStaticInitializerFactory" :java-interfaces [] :jm_getInstance jm_getInstance :jm_getInstance_0 jm_getInstance} BasicBuildGameInitializerFactory/jproto))


