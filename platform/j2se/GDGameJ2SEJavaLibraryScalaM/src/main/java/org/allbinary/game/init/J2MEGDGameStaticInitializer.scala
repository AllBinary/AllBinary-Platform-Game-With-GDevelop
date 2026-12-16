/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.init

import _root_.org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
import _root_.org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
import _root_.org.allbinary.game.resource.ResourceInitialization
import _root_.org.allbinary.game.init.GDGameStaticInitializer

class J2MEGDGameStaticInitializer(param_resourceInitializationArray : Array[ResourceInitialization], param_portion : Int) extends GDGameStaticInitializer(param_resourceInitializationArray, param_portion) {

    //Constructor
    {
        val resourceInitializationArray : Array[ResourceInitialization] = param_resourceInitializationArray
        val portion : Int = param_portion
    }

    def initFeatureResources() : Unit = {
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(new GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS))
    }

}

object J2MEGDGameStaticInitializer {
}


