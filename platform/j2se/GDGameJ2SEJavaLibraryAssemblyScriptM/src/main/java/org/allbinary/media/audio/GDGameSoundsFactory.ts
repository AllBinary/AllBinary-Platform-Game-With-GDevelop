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
// package org.allbinary.media.audio
// import org.allbinary.media.audio.SoundsFactoryInterface

@global export class GDGameSoundsFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.media.audio.GDGameSoundsFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameSoundsFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameSoundsFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameSoundsFactory.jclinitDone = true;
        GDGameSoundsFactory.jclinit_STATIC(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_STATIC: SoundsFactoryInterface | null = null;
    static get STATIC(): SoundsFactoryInterface | null {
        GDGameSoundsFactory.jclinit();
        return GDGameSoundsFactory.jv_STATIC;
    }
    static set STATIC(value: SoundsFactoryInterface | null) {
        GDGameSoundsFactory.jclinit();
        GDGameSoundsFactory.jv_STATIC = value;
    }
    static jclinit_STATIC(): void {
        GDGameSoundsFactory.jv_STATIC = new GDGameSounds().jinit_GDGameSounds_0();
    }

    jinit_GDGameSoundsFactory_0(): GDGameSoundsFactory {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance(): SoundsFactoryInterface | null {
        return GDGameSoundsFactory.STATIC;
    }
}

