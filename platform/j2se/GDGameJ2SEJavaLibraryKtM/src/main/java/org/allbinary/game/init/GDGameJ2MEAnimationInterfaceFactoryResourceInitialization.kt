/*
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

/* Generated Code Do Not Modify */
package org.allbinary.game.init

import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
import org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
import org.allbinary.animation.image.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
import org.allbinary.game.configuration.feature.GameFeatureControlledInterface
import org.allbinary.game.resource.ResourceInitialization

open class GDGameJ2MEAnimationInterfaceFactoryResourceInitialization : ResourceInitialization {
    constructor() : super() {
    }

    public override fun init() {
        val featuredAnimationInterfaceFactoryInterfaceFactory: FeaturedAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()
        featuredAnimationInterfaceFactoryInterfaceFactory.add(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS))
        featuredAnimationInterfaceFactoryInterfaceFactory.add(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory())
    }

}


