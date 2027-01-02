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

import org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization
import org.allbinary.game.resource.ResourceInitialization

open class GDGameStaticInitializerFactory : BasicBuildGameInitializerFactory {
    companion object {
        private var STATIC: GameInitializationInterface? = J2MEGDGameStaticInitializer(arrayOf<ResourceInitialization?>(GDGameJ2MEEarlyResourceInitialization(), GDGameResourceInitialization(), GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(), GDGameJ2MEAnimationInterfaceFactoryResourceInitialization()), 15)

    }

    constructor() : super()

    public override fun getInstance(): GameInitializationInterface {
        return GDGameStaticInitializerFactory.STATIC!!
    }

}


