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

using System;
using System.Linq;
using ResourceInitialization = org.allbinary.game.resource.ResourceInitialization;
using GDGameJ2MEEarlyResourceInitialization = org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization;

namespace org.allbinary.game.init;

public class GDGameStaticInitializerFactory : BasicBuildGameInitializerFactory
{
    private static GameInitializationInterface STATIC = new J2MEGDGameStaticInitializer(new ResourceInitialization[] { new GDGameJ2MEEarlyResourceInitialization(), new GDGameResourceInitialization(), new GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(), new GDGameJ2MEAnimationInterfaceFactoryResourceInitialization() }, 15);
    public override GameInitializationInterface getInstance()
    {
        return GDGameStaticInitializerFactory.STATIC;
    }

}

