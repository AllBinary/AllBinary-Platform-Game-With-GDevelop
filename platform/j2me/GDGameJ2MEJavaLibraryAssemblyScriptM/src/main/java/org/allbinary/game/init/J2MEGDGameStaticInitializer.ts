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
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// import javax.microedition.lcdui.CommandListener
// import org.allbinary.game.configuration.GDGameGameFeatures
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

@global export class J2MEGDGameStaticInitializer extends GDGameStaticInitializer {

    jclassName(): string {
        return "org.allbinary.game.init.J2MEGDGameStaticInitializer";
    }
    platformGameInitialized: bool = false;

    jfields_J2MEGDGameStaticInitializer(): void {
    this.platformGameInitialized = false;
    }
    

    jinit_J2MEGDGameStaticInitializer_2(resourceInitializationArray: StaticArray<ResourceInitialization | null> | null, portion: i32): J2MEGDGameStaticInitializer {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDGameStaticInitializer_2(resourceInitializationArray, portion);
        this.jfields_J2MEGDGameStaticInitializer();
        return this;
    }
    

    initKey(portion: i32): void {
        if (JThrowable.pending !== null) return;
        super.initKey(portion); if (JThrowable.pending !== null) return;
    }
    

    init(abeClientInformation: AbeClientInformationInterface | null, commandListener: CommandListener | null, level: i32): void {
        if (JThrowable.pending !== null) return;
        super.init(abeClientInformation, commandListener, level); if (JThrowable.pending !== null) return;
        if (this.isPlatformGameInitialized()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.setPlatformGameInitialized(true); if (JThrowable.pending !== null) return;
        jnp(ProgressCanvasFactory.getInstance()).addNormalPortion(50, "Game Options"); if (JThrowable.pending !== null) return;
        new GDGameGameFeatures().jinit_GDGameGameFeatures_0()!.init(); if (JThrowable.pending !== null) return;
    }
    

    setPlatformGameInitialized(platformGameInitialized: bool): void {
        if (JThrowable.pending !== null) return;
        this.platformGameInitialized = platformGameInitialized;
    }
    

    isPlatformGameInitialized(): bool {
        return this.platformGameInitialized;
    }
}

