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

class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory is BaseResourceAnimationInterfaceFactoryInterfaceFactory {
  javaClassName { "org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" }

    static DEFAULT_IMAGE_ANIMATIONS { "Image Animations" }

  initZeroes_GDGameImageBasedAnimationInterfaceFactor57aceFactory() {
  }
  initFields_GDGameImageBasedAnimationInterfaceFactor57aceFactory() {
  }
    
    construct new(name) {
    initZeroes_GDGameImageBasedAnimationInterfaceFactor57aceFactory()
        super(name, StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable())
    }
    

    init(level) {
        this.initImageCache(ImageCacheFactory.getInstance(), level)
    }
    

    initImageCache(imageCache, level) {
        if (this.isInitialized()) {
            return
        }
        var portion = 120
        var loadingString = JR.str(JR.objectString(this)) + " Loading: "
        var index = 0
        var progressCanvas = ProgressCanvasFactory.getInstance()
        progressCanvas.addNormalPortion(portion, JR.str(loadingString) + JR.str(Fn.new {
var jold = index
index = JR.i32(jold + 1)
return jold
}.call()))
        this.addRectangles()
        progressCanvas.addNormalPortion(portion, JR.str(loadingString) + JR.str(Fn.new {
var jold = index
index = JR.i32(jold + 1)
return jold
}.call()))
        super.init(level)
    }
    

    isLoadingLevel(level) {
        if (((level > 0) && (level < JR.i32(Integer.MAX_VALUE - 100)))) {
            return true
        } else {
            return super.isLoadingLevel(level)
        }
    }
    

    isFeature() {
        var features = Features.getInstance()
        if (((features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS)) && !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL))) {
            return true
        } else {
            return false
        }
    }
    

    addRectangles() {
    }
}

import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" for GraphicsFeatureFactory
import "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" for ProgressCanvasFactory
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/logic/StdUtil" for StdUtil
import "../../../../java/lang/Integer" for Integer

