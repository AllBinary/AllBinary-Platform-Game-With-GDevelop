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
# package org.allbinary.animation.image
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.image.opengles.OpenGLImageCacheFactory
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GraphicsFeatureFactory

# extends GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory <: JObject
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory() = new()
end


function initFieldsGDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory)
    nothing
end


function initGDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory)
        jInitBase(:GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, this, "Early OpenGL Image Animations")
        nothing
end

function newGDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory()
    initializeJavaClass(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory)
    this = GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory()
    initGDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory(this)
    this
end


function init(this::GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory, level)
        jSuperInvoke(AllBinary.initImageCache, GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, this, AllBinary.getInstance(OpenGLImageCacheFactory), level)
        nothing
end


function isFeature(this::GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory)
        local features = AllBinary.getInstance(Features)
        if AllBinary.isFeature(features, AllBinary.getInstance(GraphicsFeatureFactory).IMAGE_GRAPHICS) && AllBinary.isFeature(features, AllBinary.getInstance(GraphicsFeatureFactory).IMAGE_TO_ARRAY_GRAPHICS) && AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
            return true
        else
            return false
        end
end

