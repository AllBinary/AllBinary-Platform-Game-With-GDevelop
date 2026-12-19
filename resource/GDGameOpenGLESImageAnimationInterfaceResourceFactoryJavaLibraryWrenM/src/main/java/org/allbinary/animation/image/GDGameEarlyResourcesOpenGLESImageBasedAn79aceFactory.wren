/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDGameEarlyResourcesImageBasedAnimationI71aceFactory" for GDGameEarlyResourcesImageBasedAnimationI71aceFactory

class GDGameEarlyResourcesOpenGLESImageBasedAn79aceFactory is GDGameEarlyResourcesImageBasedAnimationI71aceFactory {
  javaClassName { "org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAn79aceFactory" }


  initZeroes_GDGameEarlyResourcesOpenGLESImageBasedAn79aceFactory() {
  }
  initFields_GDGameEarlyResourcesOpenGLESImageBasedAn79aceFactory() {
  }
    
    construct new() {
    initZeroes_GDGameEarlyResourcesOpenGLESImageBasedAn79aceFactory()
        super("Early OpenGL Image Animations")
    }
    

    init(level) {
        super.initImageCache(OpenGLImageCacheFactory.getInstance(), level)
    }
    

    isFeature() {
        var features = Features.getInstance()
        if (((features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS)) && features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL))) {
            return true
        } else {
            return false
        }
    }
}

import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/image/opengles/OpenGLImageCacheFactory" for OpenGLImageCacheFactory
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" for GraphicsFeatureFactory

