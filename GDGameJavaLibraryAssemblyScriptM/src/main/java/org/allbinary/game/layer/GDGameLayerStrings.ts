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
// package org.allbinary.game.layer

@global export class GDGameLayerStrings extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDGameLayerStrings";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameLayerStrings.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameLayerStrings.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameLayerStrings.jclinitDone = true;
        GDGameLayerStrings.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDGameLayerStrings | null = null;
    static get instance(): GDGameLayerStrings | null {
        GDGameLayerStrings.jclinit();
        return GDGameLayerStrings.jv_instance;
    }
    static set instance(value: GDGameLayerStrings | null) {
        GDGameLayerStrings.jclinit();
        GDGameLayerStrings.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDGameLayerStrings.jv_instance = new GDGameLayerStrings().jinit_GDGameLayerStrings_0();
    }
    ADD_FORCE_AL: string | null = null;
    LENGTH: string | null = null;
    MULTIPLE_TIMES: string | null = null;

    jfields_GDGameLayerStrings(): void {
    this.ADD_FORCE_AL = "AddForceUsingPolarCoordinates";
    this.LENGTH = "length: ";
    this.MULTIPLE_TIMES = "Attempting to add to cache more than 1 time: ";
    }

    jinit_GDGameLayerStrings_0(): GDGameLayerStrings {
        super.jinit_JObject_0();
        this.jfields_GDGameLayerStrings();
        return this;
    }
    

    static getInstance(): GDGameLayerStrings | null {
        return GDGameLayerStrings.instance;
    }
}

