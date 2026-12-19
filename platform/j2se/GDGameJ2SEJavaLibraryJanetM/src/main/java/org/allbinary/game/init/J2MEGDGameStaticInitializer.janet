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
(defn- GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory/jstatic_DEFAULT_IMAGE_ANIMATIONS [& args] (JR/call jfile "../../../../org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" "jstatic_DEFAULT_IMAGE_ANIMATIONS" args))
(defn- FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/game/init/GDGameStaticInitializer :as GDGameStaticInitializer)

# Java class J2MEGDGameStaticInitializer
(var jproto nil)
(var jnew_2 nil)
(var jm_initFeatureResources nil)

    
(set jnew_2 (fn jnew_2 [_resourceInitializationArray _portion]
    (var this (JR/constructorTable @{:jclass "J2MEGDGameStaticInitializer" :jname "org.allbinary.game.init.J2MEGDGameStaticInitializer"} jproto))
        (JR/initReceiver this GDGameStaticInitializer/jproto GDGameStaticInitializer/jnew_2 _resourceInitializationArray _portion)
    this))
    
(set jm_initFeatureResources (fn jm_initFeatureResources [this]
        (JR/invoke (FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance) :jm_add (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_1 (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory/jstatic_DEFAULT_IMAGE_ANIMATIONS)))))

(set jproto (table/setproto @{:java-type "J2MEGDGameStaticInitializer" :java-interfaces [] :jm_initFeatureResources jm_initFeatureResources :jm_initFeatureResources_0 jm_initFeatureResources} GDGameStaticInitializer/jproto))


