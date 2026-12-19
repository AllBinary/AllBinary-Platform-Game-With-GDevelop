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
(defn- GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "jnew_1" args))
(defn- GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS [& args] (JR/call jfile "../../../../org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS" args))
(defn- GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory" "jnew_0" args))
(defn- FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/game/resource/ResourceInitialization :as ResourceInitialization)

# Java class GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization" :jname "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization"} jproto))
    (JR/initReceiver this ResourceInitialization/jproto ResourceInitialization/jnew_0)
    this))
    
(set jm_init (fn jm_init [this]
        (var _featuredAnimationInterfaceFactoryInterfaceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance))
        (JR/invoke _featuredAnimationInterfaceFactoryInterfaceFactory :jm_add (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_1 (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS)))
        (JR/invoke _featuredAnimationInterfaceFactoryInterfaceFactory :jm_add (GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_0))))

(set jproto (table/setproto @{:java-type "GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init} ResourceInitialization/jproto))


