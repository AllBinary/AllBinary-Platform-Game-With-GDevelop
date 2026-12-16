/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.init

import _root_.org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
import _root_.org.allbinary.animation.image.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
import _root_.org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
import _root_.org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
import _root_.org.allbinary.game.resource.ResourceInitialization
import _root_.org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
import _root_.org.allbinary.input.motion.button.TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory

class GDGameJ2MEAnimationInterfaceFactoryResourceInitialization() extends ResourceInitialization {

    override def init() : Unit = {
        //TWB - TouchButton
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.createFactory())
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(new GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS))
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(new TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory())
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(new GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory())
    }

}

object GDGameJ2MEAnimationInterfaceFactoryResourceInitialization {
}


