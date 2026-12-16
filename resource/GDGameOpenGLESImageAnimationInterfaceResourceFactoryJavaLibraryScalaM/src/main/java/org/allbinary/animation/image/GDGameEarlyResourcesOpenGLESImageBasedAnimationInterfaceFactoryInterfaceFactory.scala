/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.animation.image

import _root_.org.allbinary.graphics.opengles.OpenGLFeatureFactory
import _root_.org.allbinary.image.opengles.OpenGLImageCacheFactory
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.configuration.feature.GraphicsFeatureFactory

class GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory() extends GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory("Early OpenGL Image Animations") {
    import _root_.org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.*

    override def init(level : Int) : Unit = {
        super.initImageCache(OpenGLImageCacheFactory.getInstance(), level)
    }

    override def isFeature() : Boolean = {
        var features : Features = Features.getInstance()
        if ((features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS)) && features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true
        } else {
            return false
        }
        throw new IllegalStateException()
    }

}

object GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
    export GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.{*}
}


