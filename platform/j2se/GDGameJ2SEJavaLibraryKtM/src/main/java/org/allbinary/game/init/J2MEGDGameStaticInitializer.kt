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
import org.allbinary.game.configuration.feature.GameFeatureControlledInterface
import org.allbinary.game.resource.ResourceInitialization

open class J2MEGDGameStaticInitializer : GDGameStaticInitializer {
    constructor(resourceInitializationArray: Array<ResourceInitialization?>, portion: Int) : super(resourceInitializationArray, portion) {
    }

    open fun initFeatureResources() {
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS))
    }

}


