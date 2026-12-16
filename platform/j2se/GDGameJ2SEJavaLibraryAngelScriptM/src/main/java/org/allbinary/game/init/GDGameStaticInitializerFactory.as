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
// package org.allbinary.game.init

class GDGameStaticInitializerFactory : BasicBuildGameInitializerFactory
{

    GDGameStaticInitializerFactory@ jinit_GDGameStaticInitializerFactory()
    {
        this.jinit_BasicBuildGameInitializerFactory();
        return this;
    }
    

    GameInitializationInterface@ getInstance()
    {
        return GDGameStaticInitializerFactory::STATIC;
    }
}

namespace GDGameStaticInitializerFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_STATIC = J2MEGDGameStaticInitializer().jinit_J2MEGDGameStaticInitializer(array<ResourceInitialization@> = {GDGameJ2MEEarlyResourceInitialization().jinit_GDGameJ2MEEarlyResourceInitialization(), GDGameResourceInitialization().jinit_GDGameResourceInitialization(), GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization().jinit_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(), GDGameJ2MEAnimationInterfaceFactoryResourceInitialization().jinit_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization()}, 15);
    }

    GameInitializationInterface@ jcell_STATIC;
    GameInitializationInterface@ get_STATIC() property { jclinit(); return jcell_STATIC; }
    void set_STATIC(GameInitializationInterface@ value) property { jclinit(); @jcell_STATIC = value; }
}

