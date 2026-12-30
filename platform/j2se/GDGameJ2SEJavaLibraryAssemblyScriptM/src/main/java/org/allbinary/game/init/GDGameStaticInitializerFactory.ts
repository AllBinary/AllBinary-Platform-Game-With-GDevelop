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
// import org.allbinary.game.resource.ResourceInitialization
// import org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization

@global export class GDGameStaticInitializerFactory extends BasicBuildGameInitializerFactory {

    jclassName(): string {
        return "org.allbinary.game.init.GDGameStaticInitializerFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameStaticInitializerFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameStaticInitializerFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameStaticInitializerFactory.jclinitDone = true;
        GDGameStaticInitializerFactory.jclinit_STATIC(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_STATIC: GameInitializationInterface | null = null;
    static get STATIC(): GameInitializationInterface | null {
        GDGameStaticInitializerFactory.jclinit();
        return GDGameStaticInitializerFactory.jv_STATIC;
    }
    static set STATIC(value: GameInitializationInterface | null) {
        GDGameStaticInitializerFactory.jclinit();
        GDGameStaticInitializerFactory.jv_STATIC = value;
    }
    static jclinit_STATIC(): void {
        GDGameStaticInitializerFactory.jv_STATIC = new J2MEGDGameStaticInitializer().jinit_J2MEGDGameStaticInitializer_2(StaticArray.fromArray<ResourceInitialization | null>([new GDGameJ2MEEarlyResourceInitialization().jinit_GDGameJ2MEEarlyResourceInitialization_0(), new GDGameResourceInitialization().jinit_GDGameResourceInitialization_0(), new GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization().jinit_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_0(), new GDGameJ2MEAnimationInterfaceFactoryResourceInitialization().jinit_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_0()]), 15);
    }

    jinit_GDGameStaticInitializerFactory_0(): GDGameStaticInitializerFactory {
        super.jinit_BasicBuildGameInitializerFactory_0();
        return this;
    }
    

    getInstance(): GameInitializationInterface | null {
        return GDGameStaticInitializerFactory.STATIC;
    }
}

