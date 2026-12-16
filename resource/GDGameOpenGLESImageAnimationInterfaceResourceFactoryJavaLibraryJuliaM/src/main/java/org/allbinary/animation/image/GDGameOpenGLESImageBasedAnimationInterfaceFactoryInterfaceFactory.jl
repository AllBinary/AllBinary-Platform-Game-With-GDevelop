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

# extends GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory <: JObject
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory() = new()
end


function initFieldsGDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory)
    nothing
end


function initGDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory)
        jInitBase(:GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, this, "OpenGL Image Animations")
        nothing
end

function newGDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory()
    initializeJavaClass(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory)
    this = GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory()
    initGDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory(this)
    this
end


function init(this::GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory, level)
        jSuperInvoke(AllBinary.initImageCache, GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, this, AllBinary.getInstance(OpenGLImageCacheFactory), level)
        nothing
end


function isFeature(this::GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory)
        local features = AllBinary.getInstance(Features)
        if AllBinary.isFeature(features, AllBinary.getInstance(GraphicsFeatureFactory).IMAGE_GRAPHICS) && AllBinary.isFeature(features, AllBinary.getInstance(GraphicsFeatureFactory).IMAGE_TO_ARRAY_GRAPHICS) && AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
            return true
        else
            return false
        end
end

