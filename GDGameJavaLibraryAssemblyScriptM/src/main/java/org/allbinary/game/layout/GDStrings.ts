/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

@global export class GDStrings extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDStrings";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDStrings.jclinitDone) return;
        const jsaved = JThrowable.take(); GDStrings.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDStrings.jclinitDone = true;
        GDStrings.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDStrings | null = null;
    static get instance(): GDStrings | null {
        GDStrings.jclinit();
        return GDStrings.jv_instance;
    }
    static set instance(value: GDStrings | null) {
        GDStrings.jclinit();
        GDStrings.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDStrings.jv_instance = new GDStrings().jinit_GDStrings_0();
    }
    CANVAS_NEW: string | null = null;
    SCENE_NEW: string | null = null;
    LONG_RUNNING_WHILE_LOOP: string | null = null;

    jfields_GDStrings(): void {
    this.CANVAS_NEW = "Canvas is to new to process this action: ";
    this.SCENE_NEW = "Scene is to new to process this action: ";
    this.LONG_RUNNING_WHILE_LOOP = " Long Running While Loop: ";
    }

    jinit_GDStrings_0(): GDStrings {
        super.jinit_JObject_0();
        this.jfields_GDStrings();
        return this;
    }
    

    static getInstance(): GDStrings | null {
        return GDStrings.instance;
    }
}

