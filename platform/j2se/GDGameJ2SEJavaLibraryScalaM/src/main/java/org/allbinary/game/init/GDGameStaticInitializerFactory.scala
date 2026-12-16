/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.init

import _root_.org.allbinary.game.resource.ResourceInitialization
import _root_.org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization

/**  *  * @author Berthelot, Travis  * @version 1.0  */
class GDGameStaticInitializerFactory extends BasicBuildGameInitializerFactory {
    import _root_.org.allbinary.game.init.GDGameStaticInitializerFactory.{*}

    override def getInstance() : GameInitializationInterface = {
        return GDGameStaticInitializerFactory.STATIC
    }

}

object GDGameStaticInitializerFactory {
    export BasicBuildGameInitializerFactory.{*}
    private var STATIC : GameInitializationInterface = new J2MEGDGameStaticInitializer(Array[ResourceInitialization](new GDGameJ2MEEarlyResourceInitialization(), new GDGameResourceInitialization(), new GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(), new GDGameJ2MEAnimationInterfaceFactoryResourceInitialization()), 15)

}


