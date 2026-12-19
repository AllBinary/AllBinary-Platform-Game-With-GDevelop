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
(defn- GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" "jnew_1" args))
(defn- GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory" "jnew_0" args))
(defn- FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" "jm_getInstance" args))
(defn- GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS [& args] (JR/call jfile "../../../../org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS" args))
(import ../../../../org/allbinary/game/resource/ResourceInitialization :as ResourceInitialization)
(defn- TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory/jm_createFactory [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory" "jm_createFactory" args))
(defn- TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory" "jnew_0" args))

# Java class GDGameJ2MEAnimationInterfaceFactoryResourceInitialization
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameJ2MEAnimationInterfaceFactoryResourceInitialization" :jname "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryResourceInitialization"} jproto))
    (JR/initReceiver this ResourceInitialization/jproto ResourceInitialization/jnew_0)
    this))
    
(set jm_init (fn jm_init [this]
        (JR/invoke (FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance) :jm_add (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory/jm_createFactory))
        (JR/invoke (FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance) :jm_add (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_1 (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS)))
        (JR/invoke (FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance) :jm_add (TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory/jnew_0))
        (JR/invoke (FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance) :jm_add (GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_0))))

(set jproto (table/setproto @{:java-type "GDGameJ2MEAnimationInterfaceFactoryResourceInitialization" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init} ResourceInitialization/jproto))


