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
import "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory" for BaseResourceAnimationInterfaceFactoryInterfaceFactory

class GDGameEarlyResourcesImageBasedAnimationI71aceFactory is BaseResourceAnimationInterfaceFactoryInterfaceFactory {
  javaClassName { "org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationI71aceFactory" }

    static DEFAULT_EARLY_IMAGE_ANIMATIONS { "Early Image Animations" }

  initZeroes_GDGameEarlyResourcesImageBasedAnimationI71aceFactory() {
  }
  initFields_GDGameEarlyResourcesImageBasedAnimationI71aceFactory() {
  }
    
    construct new(name) {
    initZeroes_GDGameEarlyResourcesImageBasedAnimationI71aceFactory()
        super(name, StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable())
    }
    

    init(level) {
        this.initImageCache(ImageCacheFactory.getInstance(), level)
    }
    

    initImageCache(imageCache, level) {
        if (this.isInitialized()) {
            return
        }
        super.init(level)
    }
    

    isFeature() {
        var features = Features.getInstance()
        if (((features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS)) && !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL))) {
            return true
        } else {
            return false
        }
    }
    

    isLoadingLevel(level) {
        if ((level == ResourceLoadingLevelFactory.getInstance().LOAD_EARLY.getLevel())) {
            return true
        } else {
            return super.isLoadingLevel(level)
        }
    }
    

    addRectangles() {
    }
}

import "../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory" for ResourceLoadingLevelFactory
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" for GraphicsFeatureFactory
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/logic/StdUtil" for StdUtil

