/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.animation.image

import _root_.org.allbinary.game.resource.ResourceLoadingLevelFactory
import _root_.org.allbinary.graphics.opengles.OpenGLFeatureFactory
import _root_.org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import _root_.org.allbinary.image.ImageCache
import _root_.org.allbinary.image.ImageCacheFactory
import _root_.org.allbinary.logic.StdUtil

class GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(param_name : String) extends BaseResourceAnimationInterfaceFactoryInterfaceFactory(param_name, StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable()) {
    import _root_.org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.{DEFAULT_EARLY_IMAGE_ANIMATIONS as _, *}
    def DEFAULT_EARLY_IMAGE_ANIMATIONS : String = _root_.org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS

    //    }
    //Constructor
    {
        val name : String = param_name
    }

    override def init(level : Int) : Unit = {
        this.initImageCache(ImageCacheFactory.getInstance(), level)
    }

    override def initImageCache(imageCache : ImageCache, level : Int) : Unit = {
        if (this.isInitialized()) {
            return
        }
        /*         ProgressCanvasFactory.getInstance().addPortion(portion,                 loadingString + index++);          this.add(TitleResource.RESOURCE_TITLE,                 new SingletonAnimationInterfaceFactory(                         new AllBinaryImageArraySpecialAnimation(                                 IndexedAnimationToImageArrayUtil.getInstance(                                         184, 100, TitleAnimationFactory.getInstance()))));         */
        super.init(level)
    }

    override def isFeature() : Boolean = {
        var features : Features = Features.getInstance()
        if ((features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS)) && !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true
        } else {
            return false
        }
        throw new IllegalStateException()
    }

    override def isLoadingLevel(level : Int) : Boolean = {
        if (level == ResourceLoadingLevelFactory.getInstance().LOAD_EARLY.getLevel()) {
            return true
        } else {
            return super.isLoadingLevel(level)
        }
        throw new IllegalStateException()
    }

    private def addRectangles() : Unit = {
    }

}

object GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    val DEFAULT_EARLY_IMAGE_ANIMATIONS : String = "Early Image Animations"

}


