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
// package org.allbinary.game.layout

@global export class GDObjectStrings extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDObjectStrings";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDObjectStrings.jclinitDone) return;
        const jsaved = JThrowable.take(); GDObjectStrings.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDObjectStrings.jclinitDone = true;
        GDObjectStrings.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDObjectStrings | null = null;
    static get instance(): GDObjectStrings | null {
        GDObjectStrings.jclinit();
        return GDObjectStrings.jv_instance;
    }
    static set instance(value: GDObjectStrings | null) {
        GDObjectStrings.jclinit();
        GDObjectStrings.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDObjectStrings.jv_instance = new GDObjectStrings().jinit_GDObjectStrings_0();
    }
    GDOBJECT: string | null = null;
    NAME: string | null = null;
    GD_GAME_LAYER_WAS_NULL: string | null = null;
    CALLING_GDNODE: string | null = null;

    jfields_GDObjectStrings(): void {
    this.GDOBJECT = "GDObject";
    this.NAME = "name";
    this.GD_GAME_LAYER_WAS_NULL = "GDGameLayer was null";
    this.CALLING_GDNODE = " calling GDNode: ";
    }

    jinit_GDObjectStrings_0(): GDObjectStrings {
        super.jinit_JObject_0();
        this.jfields_GDObjectStrings();
        return this;
    }
    

    static getInstance(): GDObjectStrings | null {
        return GDObjectStrings.instance;
    }
}

