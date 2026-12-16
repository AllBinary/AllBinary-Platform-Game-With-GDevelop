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
module org_allbinary_game_init_GDGameStaticInitializerFactory;

import jall;
static import org_allbinary_game_resource_ResourceInitialization;
static import org_allbinary_game_resource_GDGameJ2MEEarlyResourceInitialization;
static import org_allbinary_game_init_BasicBuildGameInitializerFactory;
static import org_allbinary_game_init_J2MEGDGameStaticInitializer;
static import org_allbinary_game_init_GDGameResourceInitialization;
static import org_allbinary_game_init_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization;
static import org_allbinary_game_init_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization;
static import org_allbinary_game_init_GameInitializationInterface;

class GDGameStaticInitializerFactory : org_allbinary_game_init_BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory
{
    alias ResourceInitialization = org_allbinary_game_resource_ResourceInitialization.ResourceInitialization;
    alias GDGameJ2MEEarlyResourceInitialization = org_allbinary_game_resource_GDGameJ2MEEarlyResourceInitialization.GDGameJ2MEEarlyResourceInitialization;
    alias BasicBuildGameInitializerFactory = org_allbinary_game_init_BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory;
    alias J2MEGDGameStaticInitializer = org_allbinary_game_init_J2MEGDGameStaticInitializer.J2MEGDGameStaticInitializer;
    alias GDGameResourceInitialization = org_allbinary_game_init_GDGameResourceInitialization.GDGameResourceInitialization;
    alias GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization = org_allbinary_game_init_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization;
    alias GDGameJ2MEAnimationInterfaceFactoryResourceInitialization = org_allbinary_game_init_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.GDGameJ2MEAnimationInterfaceFactoryResourceInitialization;
    alias GameInitializationInterface = org_allbinary_game_init_GameInitializationInterface.GameInitializationInterface;
    private static __gshared GameInitializationInterface jcell_STATIC;
    private static ref GameInitializationInterface STATIC() { jclinit(); return jcell_STATIC; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_STATIC = new J2MEGDGameStaticInitializer(jtyped(cast(ResourceInitialization[])[new GDGameJ2MEEarlyResourceInitialization(), new GDGameResourceInitialization(), new GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(), new GDGameJ2MEAnimationInterfaceFactoryResourceInitialization()]), 15);
}
    static if (__traits(hasMember, org_allbinary_game_init_BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory, "getInstance") && __traits(getOverloads, org_allbinary_game_init_BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory, "getInstance").length > 0) alias getInstance = org_allbinary_game_init_BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory.getInstance;
    

    override GameInitializationInterface getInstance()
    {
        return GDGameStaticInitializerFactory.STATIC;
    }
}

