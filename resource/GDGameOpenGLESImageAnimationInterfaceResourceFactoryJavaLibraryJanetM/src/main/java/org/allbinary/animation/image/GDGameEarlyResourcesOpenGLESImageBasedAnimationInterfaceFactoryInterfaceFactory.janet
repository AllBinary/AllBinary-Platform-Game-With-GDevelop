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
# package org.allbinary.animation.image

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- OpenGLImageCacheFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/image/opengles/OpenGLImageCacheFactory" "jm_getInstance" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GraphicsFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" "jm_getInstance" args))
(import ./GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :as GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)

# Java class GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_isFeature nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory" :jname "org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory"} jproto))
        (JR/initReceiver this GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jproto GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_1 "Early OpenGL Image Animations")
    this))
    
(set jm_init (fn jm_init [this _level]
        (JR/invokeFrom GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jproto this :jm_initImageCache (OpenGLImageCacheFactory/jm_getInstance) _level)))
    
(set jm_isFeature (fn jm_isFeature [this]
        (var _features (Features/jm_getInstance))
        (if (and (and (JR/invoke _features :jm_isFeature ((GraphicsFeatureFactory/jm_getInstance) :f_IMAGE_GRAPHICS)) (JR/invoke _features :jm_isFeature ((GraphicsFeatureFactory/jm_getInstance) :f_IMAGE_TO_ARRAY_GRAPHICS))) (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL)))
            (do
            (break true))
            (do
            (break false)))))

(set jproto (table/setproto @{:java-type "GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory" :java-interfaces [] :jm_init jm_init :jm_init_1 jm_init :jm_isFeature jm_isFeature :jm_isFeature_0 jm_isFeature} GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jproto))


